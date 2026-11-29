// ADDSET: Configure add transaction page, Autofill sheet, Quick amounts sheet.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/screens/configure_add_transaction_screen.dart';
import 'package:kuber/features/settings/widgets/autofill_sheet.dart';
import 'package:kuber/features/settings/widgets/quick_amounts_sheet.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/app_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();
  });

  late ProviderContainer container;

  Future<void> pump(WidgetTester t, {AddTxnPrefs prefs = const AddTxnPrefs()}) async {
    t.view.physicalSize = const Size(400, 1000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    container = ProviderContainer(overrides: [
      bootMotionProvider.overrideWithValue(MotionBoot(addTxn: prefs)),
      formatterProvider.overrideWithValue(AppFormatter()),
    ]);
    addTearDown(container.dispose);
    await t.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.light(const Locale('en')),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ConfigureAddTransactionScreen(),
      ),
    ));
    await t.pumpAndSettle();
  }

  AddTxnPrefs state() => container.read(addTxnPrefsProvider);
  Finder inSheet<T extends Widget>(Type sheet) =>
      find.descendant(of: find.byType(sheet), matching: find.byType(T));

  Future<void> openAutofill(WidgetTester t) async {
    await t.tap(find.text('Autofill from a suggestion'));
    await t.pumpAndSettle();
  }

  Future<void> openAmounts(WidgetTester t) async {
    await t.tap(find.text('Amounts'));
    await t.pumpAndSettle();
  }

  Future<void> typeChip(WidgetTester t, int i, String text) async {
    await t.enterText(
        find.descendant(of: find.byKey(ValueKey('chip$i')), matching: find.byType(TextField)), text);
    await t.pumpAndSettle();
  }

  bool saveEnabled(WidgetTester t) => t
      .widgetList<AppButton>(find.descendant(of: find.byType(QuickAmountsSheet), matching: find.byType(AppButton)))
      .firstWhere((b) => b.label == 'Save')
      .onPressed != null;

  testWidgets('page row says what is on, or that autofill is off', (t) async {
    await pump(t);
    expect(find.text('Fills amount, category, account'), findsOneWidget);
    await pump(t, prefs: const AddTxnPrefs(autofillAmount: false, autofillCategory: false, autofillAccount: false));
    expect(find.text('Off: only the name is filled'), findsOneWidget);
  });

  testWidgets('autofill switches update the provider and their sub text', (t) async {
    await pump(t);
    await openAutofill(t);
    final sw = inSheet<Switch>(AutofillSheet);
    expect(sw, findsNWidgets(5));
    expect(find.text('Fills ₹627'), findsOneWidget);
    expect(find.text('Left empty'), findsNWidgets(2));
    await t.tap(sw.at(3)); // Note
    await t.pumpAndSettle();
    expect(state().autofillNote, isTrue);
    await t.tap(sw.at(4)); // Tags
    await t.pumpAndSettle();
    expect(state().autofillTags, isTrue);
    await t.tap(sw.at(0)); // Amount off
    await t.pumpAndSettle();
    expect(state().autofillAmount, isFalse);
    expect(find.text('Left empty'), findsOneWidget);
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(find.text('Fills category, account, note, tags'), findsOneWidget);
  });

  testWidgets('all autofill off shows the Off text on the page', (t) async {
    await pump(t);
    await openAutofill(t);
    for (final i in [0, 1, 2]) {
      await t.tap(inSheet<Switch>(AutofillSheet).at(i));
      await t.pumpAndSettle();
    }
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(find.text('Off: only the name is filled'), findsOneWidget);
  });

  testWidgets('quick amount errors: empty, zero, duplicate; signs may coexist', (t) async {
    await pump(t);
    await openAmounts(t);
    expect(saveEnabled(t), isTrue);
    await typeChip(t, 1, '');
    expect(find.text('Enter an amount'), findsOneWidget);
    expect(saveEnabled(t), isFalse);
    await typeChip(t, 1, '0');
    expect(find.text('Must be more than ₹0'), findsOneWidget);
    await typeChip(t, 1, '50'); // same as chip 1
    expect(find.text('Already used by chip 1'), findsOneWidget);
    expect(saveEnabled(t), isFalse);
    await t.tap(find.text('−').at(1)); // chip 2 becomes -50
    await t.pumpAndSettle();
    expect(find.text('Already used by chip 1'), findsNothing);
    expect(saveEnabled(t), isTrue);
  });

  testWidgets('pasted negative sets the toggle; digits only, six at most', (t) async {
    await pump(t);
    await openAmounts(t);
    await typeChip(t, 0, '-200');
    await typeChip(t, 2, '12345678');
    await t.tap(find.text('Save'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 300));
    expect(state().quickAmounts, [-200, 100, 123456, 1000]);
    expect(find.text('Quick amounts saved'), findsOneWidget);
    await t.pumpAndSettle(const Duration(seconds: 1), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 10));
  });

  testWidgets('reset in the sheet restores the defaults', (t) async {
    await pump(t, prefs: const AddTxnPrefs(quickAmounts: [20, 200, 2000, -500]));
    await openAmounts(t);
    await t.tap(find.text('Reset to defaults').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(state().quickAmounts, AddTxnPrefs.defaultQuickAmounts);
  });

  testWidgets('page Reset row: inactive on defaults, restores when edited', (t) async {
    await pump(t, prefs: const AddTxnPrefs(quickAmounts: [20, 200, 2000, -500]));
    expect(find.text('Back to +50, +100, +500, +1000'), findsOneWidget);
    expect(find.text('−500'), findsOneWidget);
    await t.tap(find.text('Reset to defaults'));
    await t.pumpAndSettle();
    expect(state().quickAmounts, AddTxnPrefs.defaultQuickAmounts);
    expect(find.text('Using +50, +100, +500, +1000'), findsOneWidget);
  });

  testWidgets('hiding quick amounts hides the chip rows', (t) async {
    await pump(t);
    expect(find.text('Amounts'), findsOneWidget);
    await t.tap(find.byType(Switch));
    await t.pumpAndSettle();
    expect(state().quickAmountsVisible, isFalse);
    expect(find.text('Amounts'), findsNothing);
    await t.tap(find.byType(Switch));
    await t.pumpAndSettle();
    expect(state().quickAmountsVisible, isTrue);
    expect(find.text('Amounts'), findsOneWidget);
  });

  testWidgets('save persists to storage', (t) async {
    await pump(t);
    await openAmounts(t);
    await typeChip(t, 0, '20');
    await t.tap(find.text('−').at(3));
    await t.pumpAndSettle();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(state().quickAmounts, [20, 100, 500, -1000]);
    final p = await SharedPreferences.getInstance();
    expect(p.getStringList(PrefsKeys.quickAmounts), ['20', '100', '500', '-1000']);
  });
}
