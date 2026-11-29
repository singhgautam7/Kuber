// ADDSET goldens (v71.B1, v71.B2). Regenerate after an approved change:
//   flutter test --update-goldens test/v71/addset/addset_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/screens/configure_add_transaction_screen.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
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
  final themes = <String, (ThemeData Function(), double)>{
    'signature_light': (() => AppTheme.light(en), 1.0),
    'signature_dark': (() => AppTheme.dark(en), 1.0),
    'fern_light': (() => AppTheme.light(en, ThemeVariant.fern), 1.0),
    'pure_black': (() => AppTheme.dark(en, ThemeVariant.signature, true), 1.0),
    'largest_font': (() => AppTheme.light(en), 2.0),
  };

  for (final e in themes.entries) {
    for (final state in ['page', 'autofill', 'quick_amounts_error']) {
      testWidgets('${e.key} · $state', (t) async {
        t.view.physicalSize = Size(360, e.value.$2 > 1 ? 1000 : 760);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        await t.pumpWidget(ProviderScope(
          overrides: [
            bootMotionProvider.overrideWithValue(MotionBoot(
              addTxn: state == 'quick_amounts_error'
                  ? const AddTxnPrefs(quickAmounts: [50, 100, 500, 100])
                  : const AddTxnPrefs(),
            )),
            formatterProvider.overrideWithValue(AppFormatter()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: e.value.$1(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (c, child) => MediaQuery(
              data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(e.value.$2)),
              child: child!,
            ),
            home: const ConfigureAddTransactionScreen(),
          ),
        ));
        await t.pumpAndSettle();
        if (state == 'autofill') {
          await t.tap(find.text('Autofill from a suggestion'));
          await t.pumpAndSettle();
        } else if (state == 'quick_amounts_error') {
          await t.tap(find.text('Amounts'));
          await t.pumpAndSettle();
        }
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../../goldens/v71/addset/${e.key}_$state.png'));
      });
    }
  }
}
