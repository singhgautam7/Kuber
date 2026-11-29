// v7.1.0 Add transaction: optional name, autofill from the Configure switches,
// quick amounts, debounced suggestions, nothing read from storage on open,
// linked edit page.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/categories/providers/category_provider.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/tags/data/tag.dart';
import 'package:kuber/features/tags/data/tag_repository.dart';
import 'package:kuber/features/transactions/data/transaction_suggestion.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
import 'package:kuber/features/transactions/screens/add_transaction_screen.dart';
import 'package:kuber/features/transactions/services/suggestion_service.dart';
import 'package:kuber/features/transactions/widgets/amount_input.dart';
import 'package:kuber/features/transactions/widgets/linked/linked_source.dart';
import 'package:kuber/features/transactions/widgets/transaction_type_selector.dart';
import 'package:kuber/shared/widgets/kuber_skeleton.dart';
import 'package:kuber/features/transactions/helpers/transaction_display.dart';
import 'package:kuber/features/tutorial/models/tutorial_step_keys.dart';
import 'package:kuber/features/tutorial/providers/tutorial_sandbox_provider.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../../helpers/isar_test_helper.dart';
import '../../helpers/test_factories.dart';

/// Counts reads of the legacy SharedPreferences store.
class _CountingStore extends SharedPreferencesStorePlatform {
  int reads = 0;
  @override
  Future<Map<String, Object>> getAll() async {
    reads++;
    return {};
  }

  @override
  Future<bool> clear() async => true;
  @override
  Future<bool> remove(String key) async => true;
  @override
  Future<bool> setValue(String valueType, String key, Object value) async => true;
}

class _CountingSuggestions extends SuggestionService {
  _CountingSuggestions(super.isar);
  int searches = 0;
  @override
  Future<List<TransactionSuggestion>> search(String query) {
    searches++;
    return super.search(query);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Isar isar;
  setUpAll(initialiseIsarForTests);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    isar = await openTestIsar();
    await isar.writeTxn(() async {
      await isar.accounts.putAll([
        makeAccount(id: 1, name: 'Cash Wallet'),
        makeAccount(id: 2, name: 'HDFC Bank'),
      ]);
      await isar.categorys.putAll([
        makeCategory(id: 1, name: 'Groceries'),
        makeCategory(id: 2, name: 'Salary', type: 'income'),
      ]);
      await isar.tags.put(makeTag(id: 1, name: 'home'));
    });
  });
  tearDown(() => closeAndCleanIsar(isar));

  Future<void> settle(WidgetTester t, {int rounds = 8}) async {
    for (var i = 0; i < rounds; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 15)));
      await t.pump(const Duration(milliseconds: 120));
    }
  }

  late ProviderContainer container;
  Future<void> pump(
    WidgetTester t,
    Widget screen, {
    AddTxnPrefs prefs = const AddTxnPrefs(),
    List<Override> overrides = const [],
    double scale = 1,
    VoidCallback? afterWarm,
  }) async {
    // Test fonts are wider than Inter: skip overflow reports.
    final prev = FlutterError.onError;
    FlutterError.onError = (d) {
      if (d.exceptionAsString().contains('overflowed')) return;
      prev?.call(d);
    };
    addTearDown(() => FlutterError.onError = prev);
    t.view.physicalSize = const Size(360, 800);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    container = ProviderContainer(overrides: [
      isarProvider.overrideWithValue(isar),
      tutorialAwareIsarProvider.overrideWithValue(isar),
      bootMotionProvider.overrideWithValue(MotionBoot(addTxn: prefs)),
      ...overrides,
    ]);
    addTearDown(container.dispose);
    await t.runAsync(() async {
      await container.read(settingsProvider.future);
      await container.read(allAccountsProvider.future);
      await container.read(categoryMapProvider.future);
    });
    afterWarm?.call();
    final router = GoRouter(routes: [
      GoRoute(path: '/', builder: (_, _) => const Scaffold()),
      GoRoute(path: '/add', builder: (_, _) => screen),
    ]);
    await t.pumpWidget(UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light(const Locale('en')),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
      ),
    ));
    router.push('/add');
    await settle(t);
  }

  /// Lets the save snackbar's 7 s timer run out.
  Future<void> drain(WidgetTester t) => t.pump(const Duration(seconds: 8));

  const selectTitle = 'Select Account';
  Finder inKey(GlobalKey k, Finder f) => find.descendant(of: find.byKey(k), matching: f);

  group('optional name', () {
    for (final type in ['expense', 'income']) {
      testWidgets('saves a $type with an empty name', (t) async {
        await pump(
          t,
          AddTransactionScreen(
            initialType: type,
            initialAccountId: 1,
            initialCategoryId: type == 'income' ? 2 : 1,
          ),
        );
        expect(find.text('Name (optional)'), findsOneWidget);
        await t.enterText(find.descendant(of: find.byType(AmountInput), matching: find.byType(TextField)), '250');
        // Spaces-only counts as empty.
        await t.enterText(find.byKey(TutorialStepKeys.descriptionField), '   ');
        await t.tap(find.text(type == 'income' ? 'Save Income' : 'Save Expense'));
        await settle(t);
        await drain(t);
        // A loaded machine can take longer than settle's real-time window.
        for (var i = 0; i < 30 && (await t.runAsync(() => isar.transactions.count()))! < 1; i++) {
          await settle(t, rounds: 1);
        }
        final all = await t.runAsync(() => isar.transactions.where().findAll());
        expect(all, hasLength(1));
        expect(all!.single.name, '');
        expect(all.single.nameLower, '');
        expect(all.single.amount, 250);
        // No suggestion is stored for a nameless transaction.
        expect(await t.runAsync(() => isar.transactionSuggestions.count()), 0);
      });
    }

    testWidgets('saves a transfer with no name', (t) async {
      await pump(t, const AddTransactionScreen(initialType: 'transfer'));
      await t.enterText(find.descendant(of: find.byType(AmountInput), matching: find.byType(TextField)), '900');
      await t.tap(find.text(selectTitle).first);
      await settle(t);
      await t.tap(find.text('Cash Wallet').last);
      await settle(t);
      await t.tap(find.text(selectTitle).first);
      await settle(t);
      await t.tap(find.text('HDFC Bank').last);
      await settle(t);
      await t.tap(find.text('Save Transfer'));
      await settle(t);
      await drain(t);
      // Two writes; a loaded machine can take longer than settle's real-time window.
      for (var i = 0; i < 30 && (await t.runAsync(() => isar.transactions.count()))! < 2; i++) {
        await settle(t, rounds: 1);
      }
      final all = await t.runAsync(() => isar.transactions.where().findAll());
      expect(all, hasLength(2));
      expect(all!.every((x) => x.name.isEmpty && x.isTransfer), isTrue);
    });

    testWidgets('edit opens with the field empty for a nameless transaction', (t) async {
      final tx = makeTransaction(name: '', accountId: '1', categoryId: '1');
      await t.runAsync(() => isar.writeTxn(() => isar.transactions.put(tx)));
      await pump(t, AddTransactionScreen(transaction: tx));
      final field = t.widget<TextField>(find.byKey(TutorialStepKeys.descriptionField));
      expect(field.controller!.text, '');
    });
  });

  group('autofill from a suggestion', () {
    Future<void> seed(WidgetTester t, {String catType = 'expense'}) async {
      final tx = makeTransaction(
        name: 'Weekly groceries',
        amount: 627,
        categoryId: '1',
        accountId: '2',
        notes: 'a note',
      );
      await t.runAsync(() async {
        await isar.writeTxn(() => isar.transactions.put(tx));
        await TagRepository(isar).updateTransactionTags(tx.id, [1]);
        await SuggestionService(isar).upsertSuggestion(tx);
      });
    }

    Future<void> pick(WidgetTester t) async {
      await t.enterText(find.byKey(TutorialStepKeys.descriptionField), 'week');
      await t.pump(const Duration(milliseconds: 200));
      await settle(t);
      await t.tap(find.text('Weekly groceries').last);
      await settle(t, rounds: 12);
    }

    // [amount, category, account, note, tags]
    final combos = <List<bool>>[
      [false, false, false, false, false],
      [true, false, false, false, false],
      [false, true, false, false, false],
      [false, false, true, false, false],
      [false, false, false, true, false],
      [false, false, false, false, true],
      [true, true, true, true, true],
    ];
    for (final c in combos) {
      testWidgets('switches amount/category/account/note/tags = $c', (t) async {
        await seed(t);
        await pump(
          t,
          const AddTransactionScreen(),
          prefs: AddTxnPrefs(
            autofillAmount: c[0],
            autofillCategory: c[1],
            autofillAccount: c[2],
            autofillNote: c[3],
            autofillTags: c[4],
          ),
        );
        await pick(t);
        // Name always.
        expect(find.descendant(of: find.byType(TextField).first, matching: find.text('Weekly groceries')), findsOneWidget);
        expect(find.descendant(of: find.byType(AmountInput), matching: find.text('627')),
            c[0] ? findsOneWidget : findsNothing);
        expect(inKey(TutorialStepKeys.categoryPicker, find.text('Groceries')),
            c[1] ? findsOneWidget : findsNothing);
        expect(inKey(TutorialStepKeys.accountPicker, find.text('HDFC Bank')),
            c[2] ? findsOneWidget : findsNothing);
        expect(inKey(TutorialStepKeys.notesField, find.text('a note')),
            c[3] ? findsOneWidget : findsNothing);
        expect(find.text('#home'), c[4] ? findsOneWidget : findsNothing);
      });
    }

    testWidgets('never overwrites a typed amount or note', (t) async {
      await seed(t);
      await pump(t, const AddTransactionScreen(),
          prefs: const AddTxnPrefs(autofillNote: true, autofillTags: true));
      await t.enterText(find.descendant(of: find.byType(AmountInput), matching: find.byType(TextField)), '50');
      await t.enterText(
          find.descendant(of: find.byKey(TutorialStepKeys.notesField), matching: find.byType(TextField)), 'mine');
      await pick(t);
      expect(find.descendant(of: find.byType(AmountInput), matching: find.text('50')), findsOneWidget);
      expect(inKey(TutorialStepKeys.notesField, find.text('mine')), findsOneWidget);
      expect(find.text('#home'), findsOneWidget);
    });

    testWidgets('a category of the other type is not set', (t) async {
      // The suggestion says expense but points at an income-only category.
      final s = TransactionSuggestion()
        ..nameLower = 'bonus'
        ..displayName = 'Bonus'
        ..categoryId = '2'
        ..accountId = '1'
        ..type = 'expense'
        ..createdAt = DateTime.now()
        ..updatedAt = DateTime.now();
      await t.runAsync(() => isar.writeTxn(() => isar.transactionSuggestions.put(s)));
      await pump(t, const AddTransactionScreen());
      await t.enterText(find.byKey(TutorialStepKeys.descriptionField), 'bon');
      await t.pump(const Duration(milliseconds: 200));
      await settle(t);
      await t.tap(find.text('Bonus').last);
      await settle(t);
      expect(inKey(TutorialStepKeys.categoryPicker, find.text('Salary')), findsNothing);
      expect(inKey(TutorialStepKeys.accountPicker, find.text('Cash Wallet')), findsOneWidget);
    });
  });

  group('quick amounts', () {
    Future<TextEditingController> amountOnly(WidgetTester t, AddTxnPrefs prefs) async {
      final c = TextEditingController();
      addTearDown(c.dispose);
      t.view.physicalSize = const Size(360, 800);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(ProviderScope(
        overrides: [bootMotionProvider.overrideWithValue(MotionBoot(addTxn: prefs))],
        child: MaterialApp(
          theme: AppTheme.light(const Locale('en')),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AmountInput(controller: c, amountColor: Colors.black)),
        ),
      ));
      await t.pumpAndSettle();
      return c;
    }

    testWidgets('chips come from the prefs, signed; + adds, minus subtracts, floor 0', (t) async {
      final c = await amountOnly(t, const AddTxnPrefs(quickAmounts: [100, -50, 500, -1000]));
      expect(find.text('+100'), findsOneWidget);
      expect(find.text('−50'), findsOneWidget);
      expect(find.text('+500'), findsOneWidget);
      expect(find.text('−1000'), findsOneWidget);
      expect(find.text('+50'), findsNothing);
      await t.tap(find.text('+500'));
      await t.pump();
      expect(c.text, '500');
      await t.tap(find.text('−50'));
      await t.pump();
      expect(c.text, '450');
      await t.tap(find.text('−1000'));
      await t.pump();
      expect(c.text, '0');
    });

    testWidgets('hidden when switched off', (t) async {
      await amountOnly(t, const AddTxnPrefs(quickAmountsVisible: false));
      expect(find.text('+50'), findsNothing);
      expect(find.text('+1000'), findsNothing);
    });

    testWidgets('showing and hiding follows the pref', (t) async {
      await amountOnly(t, const AddTxnPrefs());
      expect(find.text('+50'), findsOneWidget);
      final c = ProviderScope.containerOf(t.element(find.byType(AmountInput)));
      await c.read(addTxnPrefsProvider.notifier).update(const AddTxnPrefs(quickAmountsVisible: false));
      await t.pumpAndSettle();
      expect(find.text('+50'), findsNothing);
    });
  });

  group('loading tiles', () {
    Finder skeletonsIn(GlobalKey k) => inKey(k, find.byType(KuberSkeleton));

    testWidgets('cached lists: no skeleton, every control drawn', (t) async {
      await pump(t, const AddTransactionScreen());
      expect(find.byType(KuberSkeleton), findsNothing);
      expect(find.byType(TransactionTypeSelector), findsOneWidget);
      expect(find.byType(AmountInput), findsOneWidget);
      expect(inKey(TutorialStepKeys.accountPicker, find.text('Select')), findsOneWidget);
    });

    testWidgets('accounts not cached: skeleton, no tap, then the value fades in', (t) async {
      final accountsState = StateProvider<AsyncValue<List<Account>>>((_) => const AsyncLoading());
      await pump(t, const AddTransactionScreen(initialAccountId: 2), overrides: [
        accountListProvider.overrideWith((ref) => ref.watch(accountsState)),
      ]);
      // Everything static is there and usable while the accounts load.
      expect(find.byType(AmountInput), findsOneWidget);
      expect(skeletonsIn(TutorialStepKeys.accountPicker), findsNWidgets(2));
      expect(skeletonsIn(TutorialStepKeys.categoryPicker), findsNothing);
      await t.tap(find.byKey(TutorialStepKeys.accountPicker), warnIfMissed: false);
      await t.pump();
      expect(find.byType(BottomSheet), findsNothing);

      final accs = await t.runAsync(() => isar.accounts.where().findAll());
      container.read(accountsState.notifier).state = AsyncData(accs!);
      await t.pump();
      await t.pump(const Duration(milliseconds: 40));
      // Mid-fade: the skeleton is leaving while the value comes in.
      expect(skeletonsIn(TutorialStepKeys.accountPicker), findsNWidgets(2));
      expect(inKey(TutorialStepKeys.accountPicker, find.text('HDFC Bank')), findsOneWidget);
      await t.pump(const Duration(milliseconds: 400));
      expect(skeletonsIn(TutorialStepKeys.accountPicker), findsNothing);
      expect(inKey(TutorialStepKeys.accountPicker, find.text('HDFC Bank')), findsOneWidget);
    });
  });

  group('performance', () {
    testWidgets('opening Add transaction reads no SharedPreferences', (t) async {
      final store = _CountingStore();
      SharedPreferences.resetStatic();
      SharedPreferencesStorePlatform.instance = store;
      final writes = AddTxnPrefsNotifier.writes;
      await pump(t, const AddTransactionScreen(), afterWarm: () => store.reads = 0);
      expect(find.byType(TransactionTypeSelector), findsOneWidget);
      expect(store.reads, 0);
      expect(AddTxnPrefsNotifier.writes, writes);
    });

    testWidgets('suggestions are debounced: one query for a burst of typing', (t) async {
      final svc = _CountingSuggestions(isar);
      final tx = makeTransaction(name: 'Weekly groceries', amount: 627);
      await t.runAsync(() async {
        await isar.writeTxn(() => isar.transactions.put(tx));
        await svc.upsertSuggestion(tx);
      });
      await pump(t, const AddTransactionScreen(),
          overrides: [suggestionServiceProvider.overrideWithValue(svc)]);
      final field = find.byKey(TutorialStepKeys.descriptionField);
      for (final s in ['w', 'we', 'wee', 'week']) {
        await t.enterText(field, s);
        await t.pump(const Duration(milliseconds: 30));
      }
      expect(svc.searches, 0, reason: 'nothing runs while typing');
      await t.pump(const Duration(milliseconds: 200));
      await settle(t);
      expect(svc.searches, 1);
      expect(find.text('Weekly groceries'), findsWidgets);
    });
  });

  group('linked edit page', () {
    testWidgets('locks amount, type, date and account; hides the selector', (t) async {
      final tx = makeTransaction(
        name: 'EMI - Home loan',
        amount: 21696,
        accountId: '2',
        categoryId: '1',
        linkedRuleType: 'loan',
        linkedRuleId: 'loan-1',
      );
      await t.runAsync(() => isar.writeTxn(() => isar.transactions.put(tx)));
      const info = LinkedSourceInfo(
        kind: LinkedKind.loan,
        sourceId: 'loan-1',
        name: 'Home loan',
        context: 'EMI 14 of 240',
      );
      await pump(t, AddTransactionScreen(transaction: tx), overrides: [
        linkedSourceInfoProvider.overrideWith((ref, _) => const AsyncData(info)),
      ]);
      expect(find.byType(LinkedSourceBanner), findsOneWidget);
      expect(find.byType(TransactionTypeSelector), findsNothing);
      expect(find.byType(LockedField), findsNWidgets(4));
      expect(find.text('Set by Home loan'.toUpperCase()), findsOneWidget);
      expect(find.text('You can change'.toUpperCase()), findsOneWidget);
      expect(find.text('HDFC Bank'), findsOneWidget);
    });
  });
}
