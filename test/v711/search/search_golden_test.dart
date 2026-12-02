// v7.1.1 More search goldens: results with the new types (custom dashboard,
// budget, saved calculation, bill split, note text, theme).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/advanced_history/data/saved_filter.dart';
import 'package:kuber/features/budgets/data/budget.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/more/screens/more_search_screen.dart';
import 'package:kuber/features/notes/data/kuber_note.dart';
import 'package:kuber/features/pro/paywall/billing_ui_state.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/tools/bill_splitter/data/bill.dart';
import 'package:kuber/features/tools/saved/data/saved_calculation.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v, null, true);
ThemeData _dark(ThemeVariant v, {bool black = false}) => AppTheme.dark(const Locale('en'), v, black, null, true);

void main() {
  late Isar isar;
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({'kuber_onboarded': true});
    await SharedPreferences.getInstance();
    await initialiseIsarForTests();
    await loadGoldenFonts();
    EditableText.debugDeterministicCursor = true;
    isar = await openTestIsar();
    final now = DateTime(2026, 11, 20);
    await isar.writeTxn(() async {
      final cat = await isar.categorys.put(Category()
        ..name = 'Trips'
        ..icon = 'flight'
        ..colorValue = 0xFF427CCF
        ..type = 'expense');
      await isar.budgets.put(Budget()
        ..categoryId = cat.toString()
        ..amount = 20000
        ..periodType = BudgetPeriodType.monthly
        ..startDate = now
        ..isRecurring = true);
      await isar.savedFilters.put(SavedFilter()
        ..name = 'Goa trip spends'
        ..queryText = ''
        ..createdAt = now
        ..updatedAt = now);
      await isar.savedCalculations.put(SavedCalculation()
        ..tool = 'emi-calculator'
        ..name = 'Trip loan EMI'
        ..inputsJson = '{}'
        ..summary = ''
        ..savedAt = now
        ..updatedAt = now);
      await isar.bills.put(Bill()
        ..name = 'Trip dinner split'
        ..totalAmount = 4200
        ..paidByPersonName = 'Me'
        ..splitType = 'equal'
        ..participants = []
        ..createdAt = now);
      await isar.kuberNotes.put(KuberNote()
        ..title = 'Packing list'
        ..content = '[{"insert":"passport, charger, trip insurance\\n"}]'
        ..createdAt = now
        ..updatedAt = now);
    });
  });
  tearDownAll(() => closeAndCleanIsar(isar).timeout(const Duration(seconds: 3), onTimeout: () {}));

  final looks = <(String, ThemeData Function(), double)>[
    ('light', () => _light(ThemeVariant.signature), 1),
    ('dark', () => _dark(ThemeVariant.signature), 1),
    ('ember', () => _light(ThemeVariant.ember), 1),
    ('pureblack', () => _dark(ThemeVariant.signature, black: true), 1),
    ('large', () => _light(ThemeVariant.signature), 2),
  ];

  for (final (name, theme, scale) in looks) {
    testWidgets('search results with new types · $name', (t) async {
      t.view.physicalSize = const Size(360, 780);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final c = ProviderContainer(overrides: [isarProvider.overrideWithValue(isar)]);
      addTearDown(c.dispose);
      await t.runAsync(() => c.read(settingsProvider.future));
      c.read(proBootstrapLoadingProvider.notifier).state = false;
      await t.pumpWidget(UncontrolledProviderScope(
        container: c,
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: theme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (ctx, child) => MediaQuery(
            data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          routerConfig: GoRouter(routes: [
            GoRoute(path: '/', builder: (_, _) => Builder(builder: (ctx) => MoreSearchScreen(hostContext: ctx))),
          ]),
        ),
      ));
      for (var i = 0; i < 8; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
        await t.pump(const Duration(milliseconds: 150));
      }
      await t.enterText(find.byType(EditableText), 'trip');
      for (var i = 0; i < 8; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
        await t.pump(const Duration(milliseconds: 150));
      }
      await settleFonts(t);
      await t.pump(const Duration(seconds: 2));
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../goldens/v711/search/results_$name.png'));
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
    });
  }
}
