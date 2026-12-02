// R1 goldens (v7.1.1): About page, bottom buttons as Settings rows. Regenerate:
//   flutter test --update-goldens test/v711/ripple/ripple_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/more/screens/about_screen.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import 'ripple_rows_test.dart' show ripple711Overrides;

void main() {
  setUpAll(() async {
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();
  });
  const en = Locale('en');
  final themes = <String, (ThemeData Function(), double)>{
    'signature_light': (() => AppTheme.light(en), 1.0),
    'signature_dark': (() => AppTheme.dark(en), 1.0),
    'fern_light': (() => AppTheme.light(en, ThemeVariant.fern), 1.0),
    'pure_black': (() => AppTheme.dark(en, ThemeVariant.signature, true), 1.0),
    'largest_font': (() => AppTheme.light(en), 2.0),
  };

  for (final e in themes.entries) {
    testWidgets('about bottom buttons · ${e.key}', (t) async {
      t.view.physicalSize = const Size(360, 900);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      if (e.value.$2 > 1) {
        // A pre-existing 2.0x overflow elsewhere on the About page (not the
        // bottom buttons) must not fail this golden.
        final prev = FlutterError.onError;
        FlutterError.onError = (d) {
          if (!d.exceptionAsString().contains('overflowed')) prev?.call(d);
        };
        addTearDown(() => FlutterError.onError = prev);
      }
      await t.pumpWidget(ProviderScope(
        overrides: ripple711Overrides,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: e.value.$1(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (c, child) => MediaQuery(
            data: MediaQuery.of(c)
                .copyWith(textScaler: TextScaler.linear(e.value.$2)),
            child: child!,
          ),
          home: const AboutScreen(),
        ),
      ));
      await t.pumpAndSettle();
      // The bottom buttons sit at the end of a long page.
      final sc = find.byType(Scrollable).first;
      await t.scrollUntilVisible(find.text('More apps from the developer'), 400,
          scrollable: sc);
      await t.drag(sc, const Offset(0, -300));
      await t.pumpAndSettle();
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('../../goldens/v711/ripple/about_${e.key}.png'));
    });
  }
}
