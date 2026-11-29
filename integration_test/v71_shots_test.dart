// ignore_for_file: depend_on_referenced_packages
// Kuber 7.1.0 device screenshots (Part J). Prints KUBER_SHOT <name>_<variant>
// at each state; the host script (shots_v71.sh in the scratchpad) saves
// `adb exec-out screencap` to specs/v7.1.0/screenshots/device/. Variants:
//   --dart-define=SHOT_VARIANTS=light,dark,pureblack   --dart-define=SHOT_TAG=2x
// Demo data only. Never run against the Kuber_QA AVD.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/investments/data/investment.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/loans/data/loan.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/settings/import/import_flow_controller.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/providers/theme_options_provider.dart';
import 'package:kuber/features/settings/screens/import_flow_screen.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/shared/widgets/kuber_nav_bar.dart' show KuberNavFab;
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

const _variants = String.fromEnvironment('SHOT_VARIANTS', defaultValue: 'light,dark');
const _tag = String.fromEnvironment('SHOT_TAG');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  const permissions = MethodChannel('flutter.baseflow.com/permissions/methods');

  /// Long press on the + button: hold the finger down in wall time.
  Future<void> holdFab(WidgetTester t) async {
    final g = await t.startGesture(t.getCenter(find.byType(KuberNavFab).first));
    await settle(t, const Duration(milliseconds: 1200));
    await g.up();
    await settle(t);
    if (find.text(en.scVoiceAddTitle).evaluate().isNotEmpty) return;
    // The pointer hold sometimes does not reach the long press after a visit
    // to the Voice add screen (debug build); the screen reader action does.
    final h = t.ensureSemantics();
    t.semantics.performAction(find.semantics.byLabel('Add transaction'), SemanticsAction.longPress);
    await settle(t, const Duration(seconds: 1));
    h.dispose();
  }

  smokeTest('v7.1.0 screenshots', (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    for (final k in [
      PrefsKeys.seenInfoAccounts,
      PrefsKeys.seenInfoLedger,
      PrefsKeys.seenInfoLoans,
      PrefsKeys.seenInfoInvestments,
    ]) {
      await prefs.setBool(k, true);
    }
    await prefs.remove(PrefsKeys.voiceAddBadgeSeen);
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(permissions, (call) async {
      switch (call.method) {
        case 'requestPermissions':
          return {for (final p in (call.arguments as List)) p: 0};
        case 'shouldShowRequestPermissionRationale':
          return false;
      }
      return 0; // denied: "Microphone is off"
    });
    await boot(t);
    final c = container(t);
    var variant = '';
    Future<void> shot(String name) async {
      debugPrint('KUBER_SHOT ${name}_$variant${_tag.isEmpty ? '' : '_$_tag'}');
      await settle(t, const Duration(milliseconds: 2000));
    }

    Future<void> closeSheet() async {
      rootNavigatorKey.currentState!.pop();
      await settle(t);
    }

    Future<void> reset() async {
      await db.writeTxn(() async {
        await db.transactions.clear();
        await db.ledgers.clear();
        await db.loans.clear();
        await db.investments.clear();
        await db.accounts.filter().not().group((q) =>
            q.nameEqualTo('Cash').or().nameEqualTo('Bank').or().nameEqualTo('Credit Card')).deleteAll();
      });
      c
        ..invalidate(transactionListProvider)
        ..invalidate(ledgerListProvider)
        ..invalidate(loanListProvider)
        ..invalidate(investmentListProvider)
        ..invalidate(allAccountsProvider);
      await settle(t);
    }

    Future<ImportFlowArgs> csvFile(String name, String text) async {
      final dir = await Directory.systemTemp.createTemp('v71shots');
      final f = File('${dir.path}/$name')..writeAsStringSync(text);
      return ImportFlowArgs(path: f.path, fileName: name, sizeBytes: f.lengthSync());
    }

    Future<void> openImport(ImportFlowArgs a) async {
      await push(t, '/more/data/import', extra: a);
      final end = DateTime.now().add(const Duration(seconds: 30));
      while (c.read(importFlowProvider).step != ImportStep.preview && DateTime.now().isBefore(end)) {
        await t.pump(const Duration(milliseconds: 100));
      }
      await settle(t, const Duration(seconds: 1));
    }

    Future<void> waitResult() async {
      final end = DateTime.now().add(const Duration(seconds: 90));
      while (c.read(importFlowProvider).step != ImportStep.result && DateTime.now().isBefore(end)) {
        await t.pump(const Duration(milliseconds: 100));
      }
      await settle(t, const Duration(seconds: 1));
    }

    final big = StringBuffer('date,name,amount,type,category,account,account_type\n');
    for (var i = 0; i < 2500; i++) {
      final d = DateTime(2024, 1, 1).add(Duration(days: i % 700, minutes: i));
      big.writeln('${d.toIso8601String()},Shot item $i,${100 + i},expense,Groceries,Shot Bank,bank');
    }
    const sampleText = _userSample;
    const bad = 'date,name,amount,type,category,account,notes,from_account,to_account,tags\n'
        '2026-11-01,Good lunch,150,expense,Food,Cash,,,,\n'
        'notadate,Bad date,100,expense,Food,Cash,,,,\n'
        '2026-11-02,Bad amount,abc,expense,Food,Cash,,,,\n'
        '2026-11-03,Bad type,100,refund,Food,Cash,,,,\n'
        '2026-11-04,,500,transfer,,Cash,,Cash,,\n'
        '2026-11-05,Good pay,900,income,Salary,Bank,,,,';

    for (final v in _variants.split(',')) {
      variant = v;
      await c.read(settingsProvider.notifier).setThemeMode(v == 'light' ? ThemeMode.light : ThemeMode.dark);
      await c.read(themeOptionsProvider.notifier).setPureBlack(v == 'pureblack');
      await c.read(addTxnPrefsProvider.notifier).update(const AddTxnPrefs());
      c.invalidate(voiceAddBadgeSeenProvider);
      await settle(t, const Duration(seconds: 1));
      await reset();

      // Add transaction: type selector
      await push(t, '/add-transaction?type=expense');
      await shot('add_txn');
      await tapFinder(t, find.byIcon(Icons.more_vert_rounded));
      await shot('add_txn_overflow');
      await tapText(t, en.addFormConfigure);
      await pumpUntil(t, find.text(en.addSetTitle));
      await shot('configure');
      await tapText(t, en.addSetAutofillRow);
      await shot('configure_autofill');
      await closeSheet();
      await tapText(t, en.addSetAmounts);
      await shot('configure_quick_amounts');
      await closeSheet();
      await back(t);
      await back(t);

      // Import: preview, account sheet, progress, result, failed group
      await openImport(await csvFile('user_sample.csv', sampleText));
      await shot('import_preview');
      await t.drag(find.byType(Scrollable).first, const Offset(0, -700));
      await settle(t);
      await shot('import_preview_accounts');
      await tapFinder(t, find.text(en.csvImpGuessedPill));
      await shot('import_account_sheet');
      await closeSheet();
      await back(t);
      await openImport(await csvFile('big.csv', big.toString()));
      c.read(importFlowProvider.notifier).setPaused(true);
      await tapFinder(t, find.textContaining(RegExp(r'^Import [\d,]+ rows?$')));
      await settle(t, const Duration(seconds: 2));
      await shot('import_progress');
      c.read(importFlowProvider.notifier).setPaused(false);
      await waitResult();
      await shot('import_result');
      await back(t);
      await openImport(await csvFile('bad_rows.csv', bad));
      await tapFinder(t, find.textContaining(RegExp(r'^Import [\d,]+ rows?$')));
      await waitResult();
      await shot('import_result_failed');
      await t.scrollUntilVisible(find.text(en.csvImpGDate('1', 1)), 200,
          scrollable: find.byType(Scrollable).first, maxScrolls: 30);
      await tapText(t, en.csvImpGDate('1', 1));
      await shot('import_failed_group');
      await closeSheet();
      await back(t);

      // Linked transactions
      await reset();
      final bank = (await db.accounts.filter().nameEqualTo('Bank').findFirst())!;
      final cat = (await db.categorys.filter().typeEqualTo('expense').findFirst())!;
      await c.read(ledgerListProvider.notifier).addLedger(
          personName: 'Rahul', type: 'lent', amount: 5000, accountId: '${bank.id}', categoryId: '${cat.id}');
      await c.read(transactionListProvider.future);
      await c.read(ledgerListProvider.future);
      await go(t, '/history');
      await settle(t, const Duration(seconds: 1));
      await tapFinder(t, find.text('Lent to Rahul'));
      await shot('linked_banner');
      await tapText(t, en.deleteLabel);
      await shot('linked_why');
      await tapText(t, en.cancelLabel, last: true);
      await closeSheet();

      // + menu with Voice add (New badge), mic off, Add menu settings
      await go(t, '/');
      await holdFab(t);
      await pumpUntil(t, find.text(en.scVoiceAddTitle));
      await shot('plus_menu');
      await tapText(t, en.scVoiceAddTitle);
      await pumpUntil(t, find.text('Microphone is off'));
      await shot('voice_mic_off');
      await back(t);
      await go(t, '/settings/add-menu');
      await pumpUntil(t, find.text(en.scAlwaysHere.toUpperCase()));
      await shot('add_menu_settings');
      await go(t, '/settings/quick-actions');
      await settle(t, const Duration(seconds: 1));
      await shot('shortcut_settings');
      await go(t, '/more/about');
      await settle(t, const Duration(seconds: 1));
      await t.scrollUntilVisible(find.text(en.aboutChangelogTitle), 250,
          scrollable: find.byType(Scrollable).first, maxScrolls: 60);
      await t.drag(find.byType(Scrollable).first, const Offset(0, -150));
      await shot('about_changelog');
      await go(t, '/more/settings');
      await settle(t, const Duration(seconds: 1));
      await t.scrollUntilVisible(find.text(en.addSetRow), 250,
          scrollable: find.byType(Scrollable).first, maxScrolls: 60);
      await shot('settings_row');
      expectNoErrors(t);
    }
    await c.read(themeOptionsProvider.notifier).setPureBlack(false);
    await c.read(settingsProvider.notifier).setThemeMode(ThemeMode.light);
  });

  // Every Motion level: Add transaction opening and the + menu (no crash, no
  // stuck animation: the menu is closed and the form left again each time).
  smokeTest('v7.1.0 motion levels: Add transaction and + menu', (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    await boot(t);
    final c = container(t);
    for (final p in MotionPreference.values) {
      await c.read(motionPreferenceProvider.notifier).set(p);
      await settle(t, const Duration(milliseconds: 500));
      await push(t, '/add-transaction?type=expense');
      expect(find.text(en.saveExpense), findsOneWidget, reason: '${p.name}: Add transaction open');
      await tapText(t, '+100');
      await back(t);
      await go(t, '/');
      await holdFab(t);
      await pumpUntil(t, find.text(en.scVoiceAddTitle), reason: '${p.name}: + menu');
      debugPrint('KUBER_SHOT motion_plus_${p.name}${_tag.isEmpty ? '' : '_$_tag'}');
      await settle(t, const Duration(seconds: 2));
      rootNavigatorKey.currentState!.pop();
      await settle(t, const Duration(seconds: 1));
      expect(find.text(en.scVoiceAddTitle), findsNothing, reason: '${p.name}: menu closed');
      expectNoErrors(t);
    }
    await c.read(motionPreferenceProvider.notifier).set(MotionPreference.auto);
  });
}

const _userSample = r'''id,date,name,amount,type,category,account,notes,from_account,to_account,tags,group,frequency
1,2013-12-17T10:30:00.000,,1000.0,transfer,,Wallet,Initial deposit,Wallet,Bank 1234,,,
3,2013-12-19T10:30:00.000,Salary,25000.0,income,Salary,Bank NRI,Salary Transfer,,,employer,INCOME,
4,2013-12-30T10:30:00.000,,20000.0,transfer,,Bank NRI,Self Withdrawal,Bank NRI,Wallet,,,
6,2014-01-13T10:30:00.000,Salary,16557.0,income,Salary,Bank NRI,Salary Transfer,,,employer,INCOME,
9,2014-01-16T11:30:00.000,,5000.0,transfer,,Wallet,,Wallet,Bank 1234,,,
11,2014-01-21T10:30:00.000,,1000.0,transfer,,Bank 1234,Trip,Bank 1234,Wallet,,,
13,2014-01-16T11:00:00.000,,10000.0,transfer,,Bank NRI,Family visit,Bank NRI,Wallet,,,
15,2014-01-24T10:30:00.000,,4000.0,transfer,,Bank NRI,Trip,Bank NRI,Wallet,,,
17,2014-01-25T10:30:00.000,,500.0,transfer,,Bank NRI,ATM,Bank NRI,Wallet,,,
19,2014-01-31T22:30:00.000,Monthly adjustment,29500.0,expense,Adjustment,Wallet,Monthly balance adjustment,,,monthly_adjustment,OTHER,
20,2026-11-02T11:53:00.000,Electricity Bill,2437.0,expense,Electricity,CRED IndusInd Credit Card,Home electricity bill,,,utility_bills|cc_expense,BILLS,''';
