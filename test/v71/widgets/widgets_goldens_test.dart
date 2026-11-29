// W2 goldens: the in-app gallery and the settings preview. Regenerate after an
// approved change:
//   flutter test --update-goldens test/v71/widgets/widgets_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/widget_sync_plan.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/widget_editor/widgets/widget_settings_preview.dart';
import 'package:kuber/features/widgets_gallery/screens/widgets_gallery_screen.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';

void main() {
  setUpAll(() async {
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();
  });
  const en = Locale('en');
  final themes = <String, (ThemeData Function(), double, ThemeVariant)>{
    'signature_light': (() => AppTheme.light(en), 1.0, ThemeVariant.signature),
    'signature_dark': (() => AppTheme.dark(en), 1.0, ThemeVariant.signature),
    'ember_light': (() => AppTheme.light(en, ThemeVariant.ember), 1.0, ThemeVariant.ember),
    'pure_black': (() => AppTheme.dark(en, ThemeVariant.signature, true), 1.0, ThemeVariant.signature),
    'largest_font': (() => AppTheme.light(en), 2.0, ThemeVariant.signature),
  };

  Widget app((ThemeData Function(), double, ThemeVariant) t, Widget home) => ProviderScope(
        overrides: [
          formatterProvider.overrideWithValue(AppFormatter()),
          bootThemeProvider.overrideWithValue((ThemeMode.light, t.$3)),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: t.$1(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (c, child) => MediaQuery(
            data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(t.$2)),
            child: child!,
          ),
          home: home,
        ),
      );

  for (final e in themes.entries) {
    testWidgets('gallery · ${e.key}', (t) async {
      t.view.physicalSize = const Size(360, 1100);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(app(e.value, const WidgetsGalleryScreen()));
      await t.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../goldens/v71/widgets/gallery_${e.key}.png'));
    });

    testWidgets('settings preview · ${e.key}', (t) async {
      t.view.physicalSize = Size(360, e.value.$2 > 1 ? 2200 : 1900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      const shown = [
        (WidgetKind.ask, WidgetColorMode.app, false),
        (WidgetKind.today, WidgetColorMode.app, false),
        (WidgetKind.today, WidgetColorMode.dark, true),
        (WidgetKind.ledger, WidgetColorMode.app, false),
        (WidgetKind.ledger, WidgetColorMode.light, true),
        (WidgetKind.calendar, WidgetColorMode.app, false),
        (WidgetKind.quick, WidgetColorMode.app, false),
        (WidgetKind.net, WidgetColorMode.app, false),
        (WidgetKind.trends, WidgetColorMode.app, false),
      ];
      await t.pumpWidget(app(
        e.value,
        Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(spacing: 8, children: [
              for (final (k, mode, hide) in shown)
                WidgetSettingsPreview(kind: k.id, options: WidgetOptions(mode: mode, hide: hide, opacity: hide ? 60 : 100)),
              Row(spacing: 8, children: [
                for (final k in [WidgetKind.voice, WidgetKind.quickAdd])
                  Expanded(child: WidgetSettingsPreview(kind: k.id, options: const WidgetOptions())),
                Expanded(child: WidgetSettingsPreview(kind: WidgetKind.voice.id, options: const WidgetOptions(mode: WidgetColorMode.dark))),
              ]),
            ]),
          ),
        ),
      ));
      await t.pumpAndSettle();
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../goldens/v71/widgets/preview_${e.key}.png'));
    });
  }
}
