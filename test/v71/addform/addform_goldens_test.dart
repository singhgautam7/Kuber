// v7.1.0 Add transaction goldens (design v71.A1): the type selector with its
// icons (default, and compact = 2.0x text on a 360 dp phone where the
// unselected pills turn icon-only) in Signature light and dark, Ember and
// Pure black, and the form itself. Regenerate with --update-goldens.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/categories/providers/category_provider.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/transactions/screens/add_transaction_screen.dart';
import 'package:kuber/features/transactions/widgets/transaction_type_selector.dart';
import 'package:kuber/features/tutorial/providers/tutorial_sandbox_provider.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';
import '../../helpers/test_factories.dart';

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v, null, true);
ThemeData _dark(ThemeVariant v, {bool black = false}) =>
    AppTheme.dark(const Locale('en'), v, black, null, true);

void main() {
  late Isar isar;
  setUpAll(() async {
    await initialiseIsarForTests();
    await loadGoldenFonts();
  });
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    isar = await openTestIsar();
    await isar.writeTxn(() async {
      await isar.accounts.put(makeAccount(id: 1, name: 'HDFC Bank'));
      await isar.categorys.put(makeCategory(id: 1, name: 'Groceries'));
    });
  });
  tearDown(() => closeAndCleanIsar(isar));

  final looks = <(String, ThemeData Function())>[
    ('signature_light', () => _light(ThemeVariant.signature)),
    ('signature_dark', () => _dark(ThemeVariant.signature)),
    ('ember_light', () => _light(ThemeVariant.ember)),
    ('pure_black', () => _dark(ThemeVariant.signature, black: true)),
  ];

  Widget app(ThemeData theme, double scale, Widget home) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (ctx, child) => MediaQuery(
          data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: home,
      );

  for (final (look, theme) in looks) {
    for (final (mode, scale) in [('default', 1.0), ('compact', 2.0)]) {
      testWidgets('type selector $mode · $look', (t) async {
        t.view.physicalSize = const Size(360, 400);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        await t.pumpWidget(app(
          theme(),
          scale,
          Builder(
            builder: (context) => Scaffold(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(20, 48, 20, 0),
                child: Column(
                  spacing: 16,
                  children: [
                    for (final sel in ['expense', 'income', 'transfer'])
                      TransactionTypeSelector(selected: sel, onSelected: (_) {}),
                  ],
                ),
              ),
            ),
          ),
        ));
        await t.pumpAndSettle();
        await expectLater(
          find.byType(Scaffold).first,
          matchesGoldenFile('../../goldens/v71/addform/selector_${mode}_$look.png'),
        );
      });
    }
  }

  for (final (look, theme) in looks.take(2)) {
    testWidgets('form · $look', (t) async {
      t.view.physicalSize = const Size(360, 780);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      AddTransactionScreen.now = () => DateTime(2026, 11, 28, 10, 25);
      addTearDown(() => AddTransactionScreen.now = DateTime.now);
      final c = ProviderContainer(overrides: [
        isarProvider.overrideWithValue(isar),
        tutorialAwareIsarProvider.overrideWithValue(isar),
      ]);
      addTearDown(c.dispose);
      await t.runAsync(() async {
        await c.read(settingsProvider.future);
        await c.read(allAccountsProvider.future);
        await c.read(categoryMapProvider.future);
      });
      await t.pumpWidget(UncontrolledProviderScope(
        container: c,
        child: app(theme(), 1, const AddTransactionScreen(initialAccountId: 1, initialCategoryId: 1)),
      ));
      for (var i = 0; i < 6; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 15)));
        await t.pump(const Duration(milliseconds: 120));
      }
      await expectLater(
        find.byType(AddTransactionScreen),
        matchesGoldenFile('../../goldens/v71/addform/form_$look.png'),
      );
    });
  }
}
