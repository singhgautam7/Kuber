// v7.1.1 History search: KuberSearchPill + a trailing button that morphs
// filter <-> accent apply tick; goldens of the open row with a typed query.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/motion.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/history/providers/history_filter_provider.dart';
import 'package:kuber/features/history/widgets/history_filter_widget.dart';
import 'package:kuber/features/tutorial/models/tutorial_step_keys.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/kuber_search_pill.dart';

import '../../helpers/golden_fonts.dart';

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v, null, true);
ThemeData _dark(ThemeVariant v, {bool black = false}) =>
    AppTheme.dark(const Locale('en'), v, black, null, true);

Future<ProviderContainer> _pump(
  WidgetTester t, {
  ThemeData? theme,
  double scale = 1,
  MotionLevel level = MotionLevel.expressive,
}) async {
  t.view.physicalSize = const Size(360, 400);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  final c = ProviderContainer();
  addTearDown(c.dispose);
  await t.pumpWidget(UncontrolledProviderScope(
    container: c,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme ?? _light(ThemeVariant.signature),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (ctx, child) => MotionScope(
        level: level,
        systemOff: false,
        child: MediaQuery(
          data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
      ),
      home: Scaffold(
        body: RepaintBoundary(
          key: const ValueKey('shot'),
          child: Align(
            alignment: Alignment.topCenter,
            child: HistoryFilterWidget(onAdvancedTap: () {}),
          ),
        ),
      ),
    ),
  ));
  return c;
}

final _trailing = find.byKey(TutorialStepKeys.historyFilterIcon);
Rect _rect(WidgetTester t) => t.getRect(_trailing);
Future<void> _settle(WidgetTester t) async {
  for (var i = 0; i < 3; i++) {
    await t.pump(const Duration(milliseconds: 400));
  }
}

void main() {
  setUpAll(loadGoldenFonts);

  testWidgets('search shows KuberSearchPill and the filter becomes the tick in place', (t) async {
    await _pump(t);
    final before = _rect(t);
    expect(find.byType(KuberSearchPill), findsNothing);
    expect(find.byIcon(Icons.tune_rounded), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    expect(find.byType(KuberSearchPill), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(find.byIcon(Icons.tune_rounded), findsNothing);
    expect(_rect(t), before, reason: 'same slot and size');
    final cs = Theme.of(t.element(_trailing)).colorScheme;
    final mat = t.widget<Material>(
        find.descendant(of: _trailing, matching: find.byType(Material)).first);
    expect(mat.color, cs.primary);
    // pill spans to the tick, full width
    expect(t.getRect(find.byType(KuberSearchPill)).right, lessThanOrEqualTo(before.left + 8));
  });

  testWidgets('tick applies the query like keyboard submit', (t) async {
    final c = await _pump(t);
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    await t.enterText(find.byType(EditableText), 'coffee');
    await t.tap(_trailing);
    await _settle(t);
    expect(c.read(historyFilterProvider).searchQuery, 'coffee');
    // applied and not editing: pill stays, filter button is back
    expect(find.byType(KuberSearchPill), findsOneWidget);
    expect(find.byIcon(Icons.tune_rounded), findsOneWidget);

    // keyboard path
    c.read(historyFilterProvider.notifier).setSearchQuery(null);
    await t.tap(find.byIcon(Icons.arrow_back_rounded));
    await _settle(t);
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    await t.enterText(find.byType(EditableText), 'tea');
    await t.testTextInput.receiveAction(TextInputAction.search);
    await _settle(t);
    expect(c.read(historyFilterProvider).searchQuery, 'tea');
  });

  testWidgets('system back collapses the open search (keyboard closed)',
      (t) async {
    final c = await _pump(t);
    // Typing, keyboard closed (field still focused).
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    await t.enterText(find.byType(EditableText), 'fo');
    await t.binding.handlePopRoute();
    await _settle(t);
    expect(find.byType(KuberSearchPill), findsNothing);
    expect(find.byIcon(Icons.tune_rounded), findsOneWidget);

    // Applied query, not editing (submitted, keyboard gone): still collapses.
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    await t.enterText(find.byType(EditableText), 'tea');
    await t.testTextInput.receiveAction(TextInputAction.search);
    await _settle(t);
    expect(c.read(historyFilterProvider).searchQuery, 'tea');
    expect(find.byType(KuberSearchPill), findsOneWidget);
    await t.binding.handlePopRoute();
    await _settle(t);
    expect(find.byType(KuberSearchPill), findsNothing);
    expect(c.read(historyFilterProvider).searchQuery, isNull);
  });

  testWidgets('back cancels; filter button returns with its badge', (t) async {
    final c = await _pump(t);
    c.read(historyFilterProvider.notifier).setType('expense');
    await t.pump();
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await _settle(t);
    expect(find.text('1'), findsNothing, reason: 'badge hidden while editing');
    await t.enterText(find.byType(EditableText), 'x');
    await t.tap(find.byIcon(Icons.arrow_back_rounded));
    await _settle(t);
    expect(find.byType(KuberSearchPill), findsNothing);
    expect(c.read(historyFilterProvider).searchQuery, isNull);
    expect(find.byIcon(Icons.tune_rounded), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('motion Off: no size animation, settles within the fade', (t) async {
    await _pump(t, level: MotionLevel.off);
    await t.tap(find.byKey(const ValueKey('search_icon')));
    await t.pump();
    await t.pump(const Duration(milliseconds: 100));
    expect(find.byType(SizeTransition), findsNothing);
    expect(find.byType(KuberSearchPill), findsOneWidget);
  });

  final looks = <(String, ThemeData Function(), double)>[
    ('signature_light', () => _light(ThemeVariant.signature), 1),
    ('signature_dark', () => _dark(ThemeVariant.signature), 1),
    ('ember_light', () => _light(ThemeVariant.ember), 1),
    ('pure_black', () => _dark(ThemeVariant.signature, black: true), 1),
    ('font_2_0', () => _light(ThemeVariant.signature), 2),
  ];
  for (final (name, theme, scale) in looks) {
    testWidgets('golden · $name', (t) async {
      EditableText.debugDeterministicCursor = true;
      addTearDown(() => EditableText.debugDeterministicCursor = false);
      await _pump(t, theme: theme(), scale: scale);
      await t.tap(find.byKey(const ValueKey('search_icon')));
      await _settle(t);
      await t.enterText(find.byType(EditableText), 'Groceries');
      await _settle(t);
      await expectLater(find.byKey(const ValueKey('shot')),
          matchesGoldenFile('../../goldens/v711/history_search/$name.png'));
    });
  }
}
