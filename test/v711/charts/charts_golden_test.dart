// Regenerate: flutter test --update-goldens test/v711/charts/charts_golden_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/money_bar_chart.dart';

import '../../helpers/golden_fonts.dart';
import '../../shared/expressive_chart/expressive_chart_test.dart'
    show chartHarness, samplePeriods;

void main() {
  setUpAll(loadGoldenFonts);
  const en = Locale('en');
  final themes = <String, ThemeData Function()>{
    'signature_light': () => AppTheme.light(en),
    'signature_dark': () => AppTheme.dark(en),
    'fern_light': () => AppTheme.light(en, ThemeVariant.fern),
    'pure_black': () => AppTheme.dark(en, ThemeVariant.signature, true),
    'largest_font': () => AppTheme.light(en),
  };

  for (final e in themes.entries) {
    final scale = e.key == 'largest_font' ? 2.0 : 1.0;
    for (final (name, n, window) in [('6m', 12, 6), ('1y_thin', 60, 30)]) {
      testWidgets('${e.key} expressive $name', (t) async {
        t.view.physicalSize = const Size(412, 460);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        await t.pumpWidget(chartHarness(
          periods: samplePeriods(n, firstKey: 1006),
          window: window,
          topGap: 180,
          theme: e.value(),
          textScale: scale,
        ));
        await t.pumpAndSettle();
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../../goldens/v711/charts/${e.key}_expressive_$name.png'));
      });
    }
    testWidgets('${e.key} fl_chart', (t) async {
      t.view.physicalSize = const Size(412, 300);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(ProviderScope(
        child: MaterialApp(
          theme: e.value(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (c, child) => MediaQuery(
              data: MediaQuery.of(c)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!),
          home: Scaffold(
            body: Builder(
              builder: (context) => Padding(
                padding: const EdgeInsets.all(20),
                child: MoneyBarChart(
                  bars: [
                    for (var i = 0; i < 10; i++)
                      MoneyBar('M$i', [100.0 + i * 30, 40.0 + (i % 3) * 20]),
                  ],
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.tertiary,
                  ],
                ),
              ),
            ),
          ),
        ),
      ));
      await t.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('../../goldens/v711/charts/${e.key}_flchart.png'));
    });
  }
}
