// v7.1.1 Pro goldens: the feature sheet and the tappable Pro table. Motion Off.
// Regenerate with --update-goldens.
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/pro/paywall/pro_feature.dart';
import 'package:kuber/features/pro/paywall/pro_feature_sheet.dart';
import 'package:kuber/features/pro/paywall/pro_page_extras.dart';
import 'package:kuber/shared/widgets/kuber_comparison_table.dart';

import '../../features/pro/trial_ui_harness.dart';
import '../../helpers/golden_fonts.dart';

class _Tolerant extends LocalFileComparator {
  _Tolerant(LocalFileComparator base) : super(base.basedir.resolve('x_test.dart'));

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(imageBytes, await getGoldenBytes(golden));
    if (result.passed || result.diffPercent <= 0.03) return true;
    final error = await generateFailureOutput(result, golden, basedir);
    throw FlutterError(error);
  }
}

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v);
ThemeData _dark(ThemeVariant v, {bool black = false}) => AppTheme.dark(const Locale('en'), v, black);

void main() {
  setUpAll(loadGoldenFonts);
  goldenFileComparator = _Tolerant(goldenFileComparator as LocalFileComparator);
  setUp(() => resetTrialPrefs());

  Future<void> shot(String name) => expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('../../goldens/v711/pro/$name.png'),
      );

  Future<void> sheet(WidgetTester t, String name, ThemeData theme,
      {double scale = 1, Size size = const Size(412, 892), ProFeatureKey f = ProFeatureKey.analytics}) async {
    await setView(t, size);
    await t.pumpWidget(trialApp(
      theme: theme,
      textScale: scale,
      body: (_) => Consumer(
        builder: (c, ref, _) => openButton((ctx) => showProFeatureSheet(ctx, ref, f)),
      ),
    ));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await shot('sheet_$name');
  }

  Future<void> table(WidgetTester t, String name, ThemeData theme,
      {double scale = 1, Size size = const Size(412, 892)}) async {
    await setView(t, size);
    await t.pumpWidget(trialApp(
      theme: theme,
      textScale: scale,
      body: (_) => SingleChildScrollView(
        padding: const EdgeInsets.all(KuberSpace.lg),
        child: KuberComparisonTable(rows: kProComparisonRows, onRowTap: (_) {}),
      ),
    ));
    await t.pumpAndSettle();
    await shot('table_$name');
  }

  final looks = <(String, ThemeData Function())>[
    ('signature_light', () => _light(ThemeVariant.signature)),
    ('signature_dark', () => _dark(ThemeVariant.signature)),
    ('ember_light', () => _light(ThemeVariant.ember)),
    ('pure_black', () => _dark(ThemeVariant.signature, black: true)),
  ];
  for (final (look, theme) in looks) {
    testWidgets('sheet $look', (t) => sheet(t, look, theme()));
    testWidgets('table $look', (t) => table(t, look, theme()));
  }
  testWidgets('sheet font 2.0', (t) => sheet(t, 'font2', _light(ThemeVariant.signature), scale: 2, size: const Size(360, 640)));
  testWidgets('sheet core font 2.0', (t) => sheet(t, 'core_font2', _dark(ThemeVariant.signature), scale: 2, size: const Size(360, 640), f: ProFeatureKey.core));
  testWidgets('table font 2.0', (t) => table(t, 'font2', _light(ThemeVariant.signature), scale: 2, size: const Size(360, 1800)));
}
