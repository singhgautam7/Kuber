// v7.1.0 VoiceHelp: example strips + "Learn how to use it" on the Voice add screen.
//   flutter test --update-goldens test/v71/voicehelp/voicehelp_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/quick_add/services/quick_add_parser.dart';
import 'package:kuber/features/quick_add/services/quick_add_voice_controller.dart';
import 'package:kuber/features/quick_add/widgets/quick_add_voice_overlay.dart';

import '../../helpers/golden_fonts.dart';

ThemeData _light() => AppTheme.light(const Locale('en'), ThemeVariant.signature, null, true);
ThemeData _dark({bool black = false}) =>
    AppTheme.dark(const Locale('en'), ThemeVariant.signature, black, null, true);

Future<QuickAddVoiceController> _pump(
  WidgetTester t, {
  ThemeData? theme,
  double scale = 1,
  VoidCallback? onLearn,
}) async {
  t.view.physicalSize = const Size(360, 780);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  final v = QuickAddVoiceController()..state.value = VoiceState.listening;
  await t.pumpWidget(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: theme ?? _light(),
    builder: (ctx, child) => MediaQuery(
      data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
      child: child!,
    ),
    home: Scaffold(
      body: Stack(children: [
        QuickAddVoiceOverlay(
          controller: v,
          onStop: () {},
          onCancel: () {},
          onTypeInstead: () {},
          onRetry: () {},
          onAllowMic: () {},
          onOpenSettings: () {},
          onLearn: onLearn,
        ),
      ]),
    ),
  ));
  await t.pump(const Duration(milliseconds: 300));
  return v;
}

void main() {
  setUpAll(loadGoldenFonts);

  test('every example parses into a valid draft', () {
    for (final e in QuickAddVoiceOverlay.examples) {
      final p = parseQuickAddMulti(e);
      expect(p.length, 1, reason: e);
      expect(p.single.isParsed, isTrue, reason: e);
    }
    expect(parseQuickAddSingle('Received 50000 salary').type, 'income');
    expect(parseQuickAddSingle('120 petrol from cash').accountHint, 'cash');
  });

  testWidgets('examples show under On-device and hide once speech arrives', (t) async {
    final v = await _pump(t, onLearn: () {});
    final lock = t.getTopLeft(find.text('On-device · nothing leaves your phone')).dy;
    for (final e in QuickAddVoiceOverlay.examples) {
      expect(t.getTopLeft(find.text('“$e”')).dy, greaterThan(lock));
    }
    double opacity() => t.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;
    expect(opacity(), 1);
    v.transcript.value = 'spent 250 on groceries';
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    expect(opacity(), 0);
    expect(find.text('Learn how to use it'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('Learn how to use it fires onLearn', (t) async {
    var n = 0;
    await _pump(t, onLearn: () => n++);
    await t.tap(find.text('Learn how to use it'));
    expect(n, 1);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('no onLearn, no button', (t) async {
    await _pump(t);
    expect(find.text('Learn how to use it'), findsNothing);
    await t.pumpWidget(const SizedBox());
  });

  final looks = <(String, ThemeData Function(), double)>[
    ('signature_light', _light, 1),
    ('signature_dark', _dark, 1),
    ('pure_black', () => _dark(black: true), 1),
    ('largest_font', _light, 2),
  ];
  for (final (look, theme, scale) in looks) {
    testWidgets('voice idle golden · $look', (t) async {
      await _pump(t, theme: theme(), scale: scale, onLearn: () {});
      await settleFonts(t);
      await t.pump(const Duration(milliseconds: 500));
      expect(t.takeException(), isNull);
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('../../goldens/v71/voicehelp/voice_idle_$look.png'));
      await t.pumpWidget(const SizedBox());
    });
  }
}
