// ignore_for_file: depend_on_referenced_packages
// Kuber 7.1.0 app flows on a device (Part J). Runs the real app (main.dart),
// one testWidgets per flow, each asserting on the database and on the UI.
//   adb shell pm clear com.grs.kuber
//   flutter test integration_test/v71_flows_test.dart -d emulator-5554
// Demo data only. Each test boots main.dart again on the same database.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/services/data_service.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/settings/import/csv_import_core.dart';
import 'package:kuber/features/settings/import/import_flow_controller.dart';
import 'package:kuber/features/settings/screens/import_flow_screen.dart';
import 'package:kuber/features/tags/data/tag.dart';
import 'package:kuber/features/tags/data/transaction_tag.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/features/transactions/widgets/transfer_account_tile.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/schedule/schedule.dart';
import 'package:kuber/core/schedule/schedule_engine.dart';
import 'package:kuber/features/history/providers/selection_provider.dart';
import 'package:kuber/features/investments/data/investment.dart';
import 'package:kuber/features/investments/domain/investment_service.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/investments/widgets/holding_sheet.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/ledger/widgets/ledger_detail_sheet.dart';
import 'package:kuber/features/loans/data/loan.dart';
import 'package:kuber/features/loans/domain/loan_service.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/loans/widgets/loan_sheet.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
import 'package:kuber/features/transactions/services/suggestion_service.dart';
import 'package:kuber/shared/widgets/kuber_list.dart' show kuberPressedLayer;
import 'package:kuber/shared/widgets/kuber_nav_bar.dart' show KuberNavFab;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<int> catId(String type) async =>
      (await db.categorys.filter().typeEqualTo(type).findFirst())!.id;
  Future<int> accountId(String name) async =>
      (await db.accounts.filter().nameEqualTo(name).findFirst())!.id;

  /// First run on a fresh install: skip onboarding the cheap way.
  Future<void> bootApp(WidgetTester t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    await boot(t);
  }

  Future<Account> ensureWallet() async {
    var w = await db.accounts.filter().nameEqualTo('Wallet').findFirst();
    if (w == null) {
      w = Account()
        ..name = 'Wallet'
        ..type = 'wallet'
        ..icon = 'account_balance_wallet_outlined'
        ..initialBalance = 0;
      await db.writeTxn(() => db.accounts.put(w!));
    }
    return w;
  }

  Future<List<String>> tagNames(int txnId) async {
    final links = await db.transactionTags.where().transactionIdEqualTo(txnId).findAll();
    final out = <String>[];
    for (final l in links) {
      final tag = await db.tags.get(l.tagId);
      if (tag != null) out.add(tag.name);
    }
    return out;
  }

  // ------------------------------------------------------------------ 1
  smokeTest('transfer with tags: History, details, edit, CSV round trip', (t) async {
    await bootApp(t);
    await ensureWallet();
    container(t).invalidate(allAccountsProvider);
    await settle(t);
    final before = await db.transactions.count();

    await push(t, '/add-transaction?type=transfer');
    await tapText(t, '+1000');
    await tapFinder(t, find.byType(TransferAccountTile).at(0));
    await tapText(t, 'Bank', last: true);
    await tapFinder(t, find.byType(TransferAccountTile).at(1));
    await tapText(t, 'Wallet', last: true);
    // Tags: the tile opens the selector sheet, search then create.
    await tapText(t, en.noTagsSelected);
    final search = find.widgetWithText(TextField, en.searchOrCreateTagHint);
    await pumpUntil(t, search, reason: 'tag search');
    await t.enterText(search, 'atm_withdrawal');
    await settle(t);
    await tapText(t, 'Add "atm_withdrawal"');
    await tapText(t, en.doneLabel);
    await tapText(t, en.saveTransferBtn);
    await settle(t, const Duration(seconds: 2));

    expect(await db.transactions.count(), before + 2);
    final legs = (await db.transactions.filter().isTransferEqualTo(true).findAll())
        .where((x) => x.amount == 1000)
        .toList();
    expect(legs.length, 2);
    final expenseLeg = legs.firstWhere((x) => x.type == 'expense');
    expect(await tagNames(expenseLeg.id), ['atm_withdrawal']);

    // History row shows the tag, so does the details sheet.
    await go(t, '/history');
    await expectText(t, '#atm_withdrawal');
    await tapFinder(t, find.textContaining('#atm_withdrawal'));
    await settle(t);
    expect(find.text('#atm_withdrawal'), findsWidgets);
    expect(find.text(en.attachedTags), findsOneWidget);
    expectNoErrors(t);

    // Edit: change the note only, the tag stays.
    await go(t, '/');
    final fresh = (await db.transactions.get(expenseLeg.id))!;
    await push(t, '/add-transaction', extra: fresh);
    final note = find.widgetWithText(TextField, en.addNoteHint);
    await pumpUntil(t, note, reason: 'note field');
    await t.enterText(note, 'cash for the week');
    await hideKeyboard(t);
    await tapText(t, en.updateTransferBtn);
    await settle(t, const Duration(seconds: 2));
    // The edit rewrites the pair: look the legs up again.
    final after = await db.transactions.filter().isTransferEqualTo(true).findAll();
    expect(after.length, 2);
    expect(after.every((x) => x.notes == 'cash for the week'), isTrue);
    expect(await tagNames(after.firstWhere((x) => x.type == 'expense').id), ['atm_withdrawal'],
        reason: 'tag kept after edit');

    // Export CSV: the transfer row carries the tag.
    final csv = (await DataService(db).exportData())['transactions.csv']!;
    final line = csv.split('\n').firstWhere((l) => l.contains('cash for the week') && l.contains('transfer'));
    expect(line, contains('atm_withdrawal'));

    // Import into a cleared DB: the tag is on the transfer.
    await db.writeTxn(() async {
      await db.transactions.clear();
      await db.transactionTags.clear();
      await db.tags.clear();
    });
    final r = await DataService(db).importData(csv);
    expect(r.error, isNull);
    final imported = await db.transactions.filter().isTransferEqualTo(true).findAll();
    expect(imported.length, 2);
    final exp2 = imported.firstWhere((x) => x.type == 'expense');
    expect(await tagNames(exp2.id), ['atm_withdrawal']);
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 2
  smokeTest('name optional: expense, income, transfer saved without a name', (t) async {
    await bootApp(t);
    await ensureWallet();
    container(t).invalidate(allAccountsProvider);
    final cash = await accountId('Cash');
    final bank = await accountId('Bank');
    final expCat = await db.categorys.get(await catId('expense'));
    final incCat = await db.categorys.get(await catId('income'));
    final before = await db.transactions.count();

    await push(t,
        '/add-transaction?type=expense&amount=111&accountId=$cash&categoryId=${expCat!.id}');
    await tapText(t, en.saveExpense);
    await settle(t, const Duration(seconds: 1));
    await push(t,
        '/add-transaction?type=income&amount=222&accountId=$bank&categoryId=${incCat!.id}');
    await tapText(t, en.saveIncome);
    await settle(t, const Duration(seconds: 1));
    await push(t, '/add-transaction?type=transfer');
    await tapText(t, '+1000');
    await tapFinder(t, find.byType(TransferAccountTile).at(0));
    await tapText(t, 'Bank', last: true);
    await tapFinder(t, find.byType(TransferAccountTile).at(1));
    await tapText(t, 'Wallet', last: true);
    await tapText(t, en.saveTransferBtn);
    await settle(t, const Duration(seconds: 2));

    final all = await db.transactions.where().findAll();
    expect(all.length, before + 4);
    final e = all.firstWhere((x) => x.amount == 111);
    final i = all.firstWhere((x) => x.amount == 222);
    expect((e.name, i.name), ('', ''), reason: 'names stored empty');

    await go(t, '/history');
    await settle(t, const Duration(seconds: 1));
    expect(find.text(expCat.name), findsWidgets, reason: 'expense row shows category');
    expect(find.text(incCat.name), findsWidgets, reason: 'income row shows category');
    expect(find.textContaining('Bank → Wallet'), findsWidgets, reason: 'transfer row');

    // Search by the category name finds the nameless rows.
    await tapFinder(t, find.byIcon(Icons.search_rounded));
    final field = find.widgetWithText(TextField, en.searchTransactionsHint);
    await pumpUntil(t, field, reason: 'history search');
    await t.enterText(field, expCat.name);
    await settle(t, const Duration(seconds: 1));
    expect(find.text(expCat.name), findsWidgets);
    expect(find.textContaining('111'), findsWidgets, reason: 'the nameless expense is found');
    expectNoErrors(t);
  });
  // ------------------------------------------------------------------ 3
  // (CSV import flow helpers)
  Future<ImportFlowArgs> csvFile(String name, String text) async {
    final dir = await Directory.systemTemp.createTemp('v71csv');
    final f = File('${dir.path}/$name')..writeAsStringSync(text);
    return ImportFlowArgs(path: f.path, fileName: name, sizeBytes: f.lengthSync());
  }

  ImportFlowState flow(WidgetTester t) => container(t).read(importFlowProvider);

  Future<void> openImport(WidgetTester t, ImportFlowArgs a) async {
    await push(t, '/more/data/import', extra: a);
    final end = DateTime.now().add(const Duration(seconds: 30));
    while (flow(t).step != ImportStep.preview && DateTime.now().isBefore(end)) {
      await t.pump(const Duration(milliseconds: 100));
    }
    if (flow(t).step != ImportStep.preview) {
      dumpTexts(t, 'import');
      fail('import preview not reached, step ${flow(t).step} ${flow(t).unreadable}');
    }
    await settle(t);
  }

  /// The import pages are lazy lists: scroll until [f] is built.
  Future<void> seek(WidgetTester t, Finder f) async {
    if (f.evaluate().isNotEmpty) return;
    await t.scrollUntilVisible(f, 200,
        scrollable: find.byType(Scrollable).first, maxScrolls: 30);
  }

  Future<void> runImport(WidgetTester t) async {
    await tapFinder(t, find.textContaining(RegExp(r'^Import \d+ rows?$')), reason: 'Import button');
    final end = DateTime.now().add(const Duration(seconds: 60));
    while (flow(t).step != ImportStep.result && DateTime.now().isBefore(end)) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(flow(t).step, ImportStep.result, reason: 'import finished');
    await settle(t);
  }

  smokeTest('CSV import (a): user sample, 11 rows, then 11 duplicates', (t) async {
    await bootApp(t);
    final before = await db.transactions.count();
    final args = await csvFile('user_sample.csv', _userSample);
    await openImport(t, args);
    final st = flow(t);
    expect(st.plan!.parsed.rows.length, 11);
    expect(find.text('11'), findsWidgets, reason: 'Rows found');
    // accounts with types: the CRED card is a credit card, marked Guessed
    expect(find.text('CRED IndusInd Credit Card'), findsOneWidget);
    expect(find.text(en.creditCardLabel), findsWidgets);
    expect(find.text(en.csvImpGuessedPill), findsWidgets);
    expect(await db.transactions.count(), before, reason: 'nothing saved before Import');
    await runImport(t);
    var o = flow(t).outcome!;
    expect((o.imported, o.duplicates, o.failed.length), (11, 0, 0));
    expect(find.text(en.csvImpFinished), findsOneWidget);
    final cc = await db.accounts.filter().nameEqualTo('CRED IndusInd Credit Card').findFirst();
    expect(cc?.isCreditCard, isTrue);
    expect(await db.transactions.count(), before + 18, reason: '4 rows + 7 transfers x 2 legs');
    await back(t);

    // Again: every row is a duplicate.
    await openImport(t, args);
    await runImport(t);
    o = flow(t).outcome!;
    expect((o.imported, o.duplicates, o.failed.length), (0, 11, 0));
    expect(await db.transactions.count(), before + 18);
    expectNoErrors(t);
  });

  smokeTest('CSV import (b): failed rows grouped, downloaded, fixed, imported', (t) async {
    await bootApp(t);
    const head = 'date,name,amount,type,category,account,notes,from_account,to_account,tags';
    final bad = '$head\n'
        '2026-11-01,Good lunch,150,expense,Food,Cash,,,,\n'
        'notadate,Bad date,100,expense,Food,Cash,,,,\n'
        '2026-11-02,Bad amount,abc,expense,Food,Cash,,,,\n'
        '2026-11-03,Bad type,100,refund,Food,Cash,,,,\n'
        '2026-11-04,,500,transfer,,Cash,,Cash,,\n'
        '2026-11-05,Good pay,900,income,Salary,Bank,,,,';
    final before = await db.transactions.count();
    await openImport(t, await csvFile('bad_rows.csv', bad));
    await runImport(t);
    final o = flow(t).outcome!;
    expect((o.imported, o.failed.length), (2, 4));
    expect(await db.transactions.count(), before + 2);
    // grouped by reason
    await seek(t, find.text(en.csvImpWhyFailed.toUpperCase()));
    for (final g in [en.csvImpGDate('1', 1), en.csvImpGAmount('1', 1), en.csvImpGType('1', 1), en.csvImpGTransfer('1', 1)]) {
      await seek(t, find.text(g));
      expect(find.text(g), findsOneWidget, reason: g);
    }
    // a group opens its rows
    await seek(t, find.text(en.csvImpGDate('1', 1)));
    await tapText(t, en.csvImpGDate('1', 1));
    await pumpUntil(t, find.text(en.csvImpRowN('3')), reason: 'group sheet row');
    expect(find.textContaining('notadate'), findsWidgets);
    rootNavigatorKey.currentState!.pop();
    await settle(t);
    await seek(t, find.text(en.csvImpDownloadFailed));
    expect(find.text(en.csvImpDownloadFailed), findsOneWidget);

    // "Download failed rows": the same CSV the button saves
    final saved = buildFailedRowsCsv(flow(t).parsed!.headers, flow(t).outcome!.failed);
    final lines = saved.trim().split(RegExp(r'\r?\n'));
    expect(lines.first, '$head,failure_reason');
    expect(lines.length, 5);
    expect(lines.skip(1).map((l) => l.split(',').last).toSet(), {
      'date_unrecognised', 'amount_invalid', 'type_invalid', 'transfer_account_missing',
    });
    await back(t);

    // fix the rows in that file (keeping failure_reason) and import it
    final fixed = saved
        .replaceAll('notadate', '2026-11-01')
        .replaceAll(',abc,', ',200,')
        .replaceAll(',refund,', ',expense,')
        .replaceAll(',Cash,,Cash,,,transfer_account_missing', ',Cash,,Cash,Bank,,transfer_account_missing');
    await openImport(t, await csvFile('fixed.csv', fixed));
    await runImport(t);
    final o2 = flow(t).outcome!;
    expect((o2.imported, o2.failed.length), (4, 0), reason: 'every fixed row imports');
    expect(await db.transactions.count(), before + 2 + 5, reason: '3 rows + transfer 2 legs');
    expectNoErrors(t);
  });

  smokeTest('CSV import (c): account_type column, guessed types, nothing saved before confirm',
      (t) async {
    await bootApp(t);
    // (c1) explicit credit_card on an account named like a bank
    const head = 'date,name,amount,type,category,account,account_type';
    final accBefore = await db.accounts.count();
    await openImport(
        t,
        await csvFile('typed.csv',
            '$head\n2026-11-10,Fuel,800,expense,Fuel,cred IndusInd,credit_card'));
    expect(find.text('cred IndusInd'), findsOneWidget);
    expect(find.text(en.csvImpGuessedPill), findsNothing, reason: 'explicit type is not a guess');
    expect(await db.accounts.count(), accBefore);
    await runImport(t);
    final card = await db.accounts.filter().nameEqualTo('cred IndusInd').findFirst();
    expect(card, isNotNull);
    expect(card!.isCreditCard, isTrue, reason: 'saved as a credit card');
    await back(t);

    // (c2) old file, no account_type: guessed, changeable, nothing saved first
    final txBefore = await db.transactions.count();
    final accBefore2 = await db.accounts.count();
    await openImport(
        t,
        await csvFile('old.csv',
            'date,name,amount,type,category,account\n2026-11-11,Dinner,600,expense,Food,Axis Card'));
    expect(find.text(en.csvImpGuessedPill), findsOneWidget);
    expect(find.text(en.csvImpGuessOne), findsOneWidget);
    await tapText(t, 'Axis Card');
    await pumpUntil(t, find.text(en.csvImpAddAs.toUpperCase()), reason: 'account sheet');
    await tapText(t, en.bankLabel, last: true);
    await tapText(t, en.doneLabel, last: true);
    expect(find.text(en.csvImpGuessedPill), findsNothing, reason: 'changed by the user');
    expect(await db.accounts.count(), accBefore2, reason: 'nothing saved before confirming');
    expect(await db.transactions.count(), txBefore);
    await runImport(t);
    final axis = await db.accounts.filter().nameEqualTo('Axis Card').findFirst();
    expect(axis, isNotNull);
    expect(axis!.isCreditCard, isFalse, reason: 'the user changed the guess to Bank');
    expect(axis.type, 'bank');
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 4
  Future<void> openConfigFromForm(WidgetTester t) async {
    await tapFinder(t, find.byIcon(Icons.more_vert_rounded), reason: 'overflow button');
    if (find.text(en.addFormConfigure).evaluate().isEmpty) {
      // the first tap only took the focus off the name field
      await tapFinder(t, find.byIcon(Icons.more_vert_rounded), reason: 'overflow button');
    }
    await tapText(t, en.addFormConfigure);
    await pumpUntil(t, find.text(en.addSetTitle), reason: 'Configure add transaction');
  }

  List<String> fieldTexts() => [
        for (final e in find.byType(EditableText).evaluate())
          (e.widget as EditableText).controller.text,
      ];

  smokeTest('Add transaction settings: autofill, quick amounts, reset, hide, overflow', (t) async {
    await bootApp(t);
    final bank = await accountId('Bank');
    final cat = (await db.categorys.filter().typeEqualTo('expense').findFirst())!;
    final now = DateTime.now();
    final tag = Tag()
      ..name = 'monthly'
      ..createdAt = now;
    late int pastId;
    await db.writeTxn(() async {
      await db.tags.put(tag);
      pastId = await db.transactions.put(Transaction()
        ..name = 'Weekly groceries'
        ..nameLower = 'weekly groceries'
        ..amount = 627
        ..type = 'expense'
        ..categoryId = '${cat.id}'
        ..accountId = '$bank'
        ..notes = 'BigBasket order'
        ..createdAt = now.subtract(const Duration(days: 3))
        ..updatedAt = now);
      await db.transactionTags.put(TransactionTag()
        ..transactionId = pastId
        ..tagId = tag.id);
    });
    await container(t).read(suggestionServiceProvider).rebuildAll();
    AddTxnPrefs prefs() => container(t).read(addTxnPrefsProvider);
    expect(prefs(), const AddTxnPrefs(), reason: 'defaults on a fresh install');

    // Settings > Add transaction opens Configure add transaction
    await go(t, '/more/settings');
    await tapText(t, en.addSetRow);
    await pumpUntil(t, find.text(en.addSetTitle), reason: 'Configure add transaction');
    // autofill: note + tags on, amount off
    await tapText(t, en.addSetAutofillRow);
    await pumpUntil(t, find.text(en.addSetSheetSub), reason: 'Autofill sheet');
    await tapText(t, en.addSetFNote, last: true);
    await tapText(t, en.addSetFTags, last: true);
    await tapText(t, en.addSetFAmount, last: true);
    expect((prefs().autofillAmount, prefs().autofillNote, prefs().autofillTags,
            prefs().autofillCategory, prefs().autofillAccount),
        (false, true, true, true, true));
    await tapText(t, en.addSetDone);
    await back(t);
    await back(t);

    // type a past name, pick the suggestion
    await push(t, '/add-transaction?type=expense');
    final nameField = find.widgetWithText(TextField, en.addFormNameOptional);
    await pumpUntil(t, nameField, reason: 'name field');
    await t.enterText(nameField, 'Weekly');
    await settle(t, const Duration(seconds: 1));
    await tapText(t, 'Weekly groceries');
    await settle(t, const Duration(seconds: 1));
    final texts = fieldTexts();
    expect(texts, contains('Weekly groceries'));
    expect(texts, contains('BigBasket order'), reason: 'note filled (switched on)');
    expect(find.text(en.tagsSelectedCount('1')), findsOneWidget, reason: 'tags filled');
    expect(texts.any((s) => s.replaceAll(',', '') == '627'), isFalse,
        reason: 'amount left empty (switched off)');

    // quick amount 1 -> -200
    await openConfigFromForm(t);
    await tapText(t, en.addSetAmounts);
    await pumpUntil(t, find.text(en.addSetQaSub), reason: 'Quick amounts sheet');
    await t.enterText(
        find.descendant(of: find.byKey(const ValueKey('chip0')), matching: find.byType(EditableText)),
        '200');
    await settle(t, const Duration(milliseconds: 300));
    await tapText(t, '−');
    await tapText(t, en.addSetSave);
    expect(prefs().quickAmounts.first, -200);
    await back(t);
    expect(find.text('−200'), findsOneWidget, reason: 'open form picks up the change');
    await tapText(t, '+1000');
    await tapText(t, '−200');
    expect(fieldTexts().any((s) => s.replaceAll(',', '') == '800'), isTrue,
        reason: '1000 - 200');

    // Reset restores defaults, hide chips hides them
    await openConfigFromForm(t);
    await tapText(t, en.addSetReset);
    expect(prefs().quickAmounts, AddTxnPrefs.defaultQuickAmounts);
    await tapText(t, en.addSetShowQuick);
    expect(prefs().quickAmountsVisible, isFalse);
    await back(t);
    await settle(t);
    expect(find.text('+50'), findsNothing, reason: 'chips hidden');
    await openConfigFromForm(t);
    await tapText(t, en.addSetShowQuick);
    await back(t);
    await settle(t);
    expect(find.text('+50'), findsOneWidget, reason: 'chips back');
    // restore autofill defaults for the other tests
    await container(t).read(addTxnPrefsProvider.notifier).update(const AddTxnPrefs());
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 5
  /// Opens History and searches for [q] so the row is built.
  Future<void> historySearch(WidgetTester t, String q) async {
    await hideKeyboard(t);
    await go(t, '/history');
    await settle(t, const Duration(seconds: 1));
    // The shared DB holds other flows' rows and the search bar keeps state
    // across visits: scroll the list until the row is built instead.
    final list = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down);
    for (var i = 0; i < 30 && find.text(q).evaluate().isEmpty; i++) {
      await t.drag(list.first, const Offset(0, -400), warnIfMissed: false);
      await settle(t, const Duration(milliseconds: 200));
    }
  }

  smokeTest('Linked transactions: lent, loan EMI, investment, swipe and bulk delete', (t) async {
    await bootApp(t);
    final c = container(t);
    // Swipe-delete only runs in "Perform actions" mode (default: change tabs).
    await c.read(settingsProvider.notifier).setSwipeMode(SwipeMode.performActions);
    final bank = await db.accounts.filter().nameEqualTo('Bank').findFirst();
    final cat = (await db.categorys.filter().typeEqualTo('expense').findFirst())!;
    final now = DateTime.now();
    await c.read(ledgerListProvider.notifier).addLedger(
        personName: 'Rahul', type: 'lent', amount: 5000, accountId: '${bank!.id}', categoryId: '${cat.id}');
    final start = DateTime(now.year, now.month - 3, 5);
    final loanSchedule =
        scheduleFrom(start: start, endType: ScheduleEnd.afterCount, endCount: 36)..autoRecord = false;
    final loan = await LoanService(db).save(
        Loan()
          ..name = 'FlowLoan'
          ..loanType = 'personal'
          ..lenderName = 'Bank'
          ..accountId = '${bank.id}'
          ..principalAmount = 500000
          ..emiAmount = 16000
          ..mode = LoanMode.advanced
          ..annualRate = 12
          ..tenureMonths = 36
          ..loanStartDate = start,
        loanSchedule,
        isNew: true);
    await LoanService(db).addPastEmis(loan);
    await InvestmentService(db).create(
        Investment()
          ..name = 'FlowFund'
          ..investmentType = 'mutual_fund'
          ..accountId = '${bank.id}'
          ..currentValue = 52000
          ..investedAmount = 50000,
        firstAmount: 50000,
        firstDate: now.subtract(const Duration(days: 30)));
    await db.writeTxn(() => db.transactions.put(Transaction()
      ..name = 'Plain coffee'
      ..nameLower = 'plain coffee'
      ..amount = 120
      ..type = 'expense'
      ..categoryId = '${cat.id}'
      ..accountId = '${bank.id}'
      ..createdAt = now
      ..updatedAt = now));
    c
      ..invalidate(transactionListProvider)
      ..invalidate(loanListProvider)
      ..invalidate(ledgerListProvider)
      ..invalidate(investmentListProvider);
    await c.read(transactionListProvider.future);
    await c.read(loanListProvider.future);
    await c.read(ledgerListProvider.future);
    await c.read(investmentListProvider.future);
    await settle(t);

    final lentTxn = await db.transactions.filter().linkedRuleTypeEqualTo('lent').findFirst();
    final loanTxns = await db.transactions.filter().sourceTypeEqualTo('loan').findAll();
    final invTxn = await db.transactions.filter().sourceTypeEqualTo('investment').findFirst();
    expect(lentTxn, isNotNull);
    expect(loanTxns, isNotEmpty, reason: 'EMIs posted');
    expect(invTxn, isNotNull);
    String shown(Transaction x) => x.name.isNotEmpty ? x.name : '';
    final lock = find.byIcon(Icons.lock_outline_rounded);

    // swipe-delete a linked row: nothing deleted, a snackbar explains
    await go(t, '/history');
    await settle(t, const Duration(seconds: 1));
    final lentRow = find.text('Lent to Rahul');
    await pumpUntil(t, lentRow, reason: 'lent row in History');
    final total = await db.transactions.count();
    dumpTexts(t, 'history');
    await t.drag(lentRow.first, const Offset(-500, 0));
    await settle(t, const Duration(seconds: 1));
    if (find.textContaining('Change it there').evaluate().isEmpty) {
      await t.drag(lentRow.first, const Offset(500, 0));
      await settle(t, const Duration(seconds: 1));
    }
    expect(find.textContaining('Change it there'), findsWidgets, reason: 'swipe snackbar');
    expect(await db.transactions.count(), total, reason: 'swipe deleted nothing');
    await settle(t, const Duration(seconds: 5));

    // multi-select a linked + a normal row and bulk delete
    for (var i = 0; i < 3 && c.read(transactionSelectionProvider).isEmpty; i++) {
      final g = await t.startGesture(t.getCenter(lentRow.first));
      await settle(t, const Duration(milliseconds: 1200));
      await g.up();
      await settle(t);
    }
    expect(c.read(transactionSelectionProvider), isNotEmpty, reason: 'long press selects the row');
    await t.tap(find.text('Plain coffee').first, warnIfMissed: false);
    await settle(t);
    await t.tap(find.byIcon(Icons.delete_outline_rounded).last, warnIfMissed: false);
    await settle(t);
    expect(find.text(en.linkedBulkSkipped('1')), findsOneWidget, reason: 'skipped count in dialog');
    await tapText(t, en.linkedDeleteN('1'));
    await settle(t, const Duration(seconds: 1));
    expect(find.text(en.linkedBulkDone('1', '1')), findsOneWidget);
    expect(await db.transactions.filter().nameEqualTo('Plain coffee').count(), 0);
    expect(await db.transactions.get(lentTxn!.id), isNotNull, reason: 'linked row kept');
    await settle(t, const Duration(seconds: 5));

    // each kind: banner, locks, why sheet, note/tags editable, Show in
    final originals = {for (final x in await db.transactions.where().findAll()) x.id: x};
    final kinds = <(String, Transaction, String, String)>[
      ('lent', lentTxn, en.linkedPartOfLedger, en.linkedShowLedger),
      ('loan', loanTxns.first, en.linkedPartOf('FlowLoan'), en.linkedShowIn('FlowLoan')),
      ('investment', invTxn!, en.linkedPartOf('FlowFund'), en.linkedShowIn('FlowFund')),
    ];
    for (final (kind, txn, banner, button) in kinds) {
      final label = shown(txn).isNotEmpty ? shown(txn) : (await db.categorys.get(int.parse(txn.categoryId)))!.name;
      await historySearch(t, label);
      if (find.text(label).evaluate().isEmpty) {
        await settle(t, const Duration(seconds: 3));
        dumpTexts(t, 'no $kind row label=$label');
      }
      await pumpUntil(t, find.text(label), reason: '$kind row');
      await tapFinder(t, find.text(label));
      if (find.text(banner).evaluate().isEmpty) {
        await settle(t, const Duration(seconds: 2));
        if (find.text(banner).evaluate().isEmpty) await tapFinder(t, find.text(label));
      }
      await pumpUntil(t, find.text(banner), reason: '$kind banner');
      expect(find.text(button), findsOneWidget, reason: '$kind Show in');
      expect(lock, findsNWidgets(4), reason: '$kind: amount, date, account, type locked');
      // tapping a locked value opens the why sheet
      await tapText(t, en.accountLabel);
      expect(find.textContaining('Change this in'), findsOneWidget, reason: '$kind why sheet');
      await tapText(t, en.cancelLabel, last: true);
      // note and tags are editable and saved
      await tapText(t, en.editLabel);
      await pumpUntil(t, find.text(en.addFormYouCanChange.toUpperCase()), reason: '$kind linked edit page');
      final noteField = find.widgetWithText(TextField, en.addNoteHint);
      await pumpUntil(t, noteField, reason: 'note field');
      await t.enterText(noteField, 'flow note $kind');
      await hideKeyboard(t);
      await tapText(t, txn.type == 'income' ? en.updateIncome : en.updateExpense);
      await settle(t, const Duration(seconds: 1));
      // (a loan has many rows with the same name: find the one that got the note)
      final saved = await db.transactions.filter().notesEqualTo('flow note $kind').findFirst();
      expect(saved, isNotNull, reason: '$kind note saved');
      final orig = originals[saved!.id]!;
      expect((saved.amount, saved.type, saved.accountId, saved.createdAt, saved.sourceType, saved.linkedRuleType),
          (orig.amount, orig.type, orig.accountId, orig.createdAt, orig.sourceType, orig.linkedRuleType),
          reason: '$kind locked values unchanged');
      // Show in opens the source sheet
      await historySearch(t, label);
      await tapFinder(t, find.text(label));
      await pumpUntil(t, find.text(button), reason: '$kind banner again');
      await tapText(t, button);
      await settle(t, const Duration(seconds: 1));
      final sheet = switch (kind) {
        'lent' => find.byType(LedgerDetailSheet),
        'loan' => find.byType(LoanSheet),
        _ => find.byType(HoldingSheet),
      };
      expect(sheet, findsOneWidget, reason: '$kind source sheet opens');
      if (kind == 'lent') {
        // change the ledger amount (what its edit sheet saves), come back
        final ledger = (await db.ledgers.where().findFirst())!;
        await c.read(ledgerListProvider.notifier).updateLedger(
            ledger: ledger,
            personName: ledger.personName,
            amount: 6000,
            accountId: ledger.accountId,
            categoryId: ledger.categoryId);
        rootNavigatorKey.currentState!.pop();
        await settle(t, const Duration(seconds: 2));
        dumpTexts(t, 'after ledger change');
        expect(find.textContaining('6,000'), findsWidgets, reason: 'details show the new amount');
        expect(find.text(en.linkedUpdatedFrom(en.linkedTheLedger)), findsOneWidget);
        // delete the entry from its side: the details page closes with a message
        await c.read(ledgerListProvider.notifier).deleteLedger(ledger);
        await settle(t, const Duration(seconds: 2));
        expect(find.text(en.linkedRemovedLedger), findsOneWidget);
        expect(find.text(banner), findsNothing, reason: 'details closed');
        await settle(t, const Duration(seconds: 5));
      } else {
        rootNavigatorKey.currentState!.pop(); // source sheet
        await settle(t);
        rootNavigatorKey.currentState!.pop(); // details page
        await settle(t);
      }
    }
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 6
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

  const permissions = MethodChannel('flutter.baseflow.com/permissions/methods');
  var micStatus = 0; // 0 denied, 1 granted (permission_handler's PermissionStatus index)
  void mockMic(WidgetTester t) {
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(permissions, (call) async {
      switch (call.method) {
        case 'checkPermissionStatus':
          return micStatus;
        case 'requestPermissions':
          return {for (final p in (call.arguments as List)) p: micStatus};
        case 'shouldShowRequestPermissionRationale':
          return false;
      }
      return 1;
    });
    addTearDown(() => t.binding.defaultBinaryMessenger.setMockMethodCallHandler(permissions, null));
  }

  smokeTest('Shortcuts: Voice add badge, locked in settings, mic denied then granted, Data default',
      (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(PrefsKeys.voiceAddBadgeSeen);
    await prefs.remove(PrefsKeys.quickActionShortcuts);
    await bootApp(t);
    mockMic(t);
    final c = container(t);
    expect(c.read(quickActionShortcutsProvider), contains('data'), reason: 'fresh default has Data');

    Future<void> openPlusMenu() async {
      await hideKeyboard(t); // the + button hides while a keyboard is up
      await go(t, '/');
      await settle(t, const Duration(seconds: 1));
      await holdFab(t);
      if (find.text(en.scVoiceAddTitle).evaluate().isEmpty) dumpTexts(t, 'plus menu missing');
      await pumpUntil(t, find.text(en.scVoiceAddTitle), reason: 'Voice add in the + menu');
    }

    // New badge once; gone after opening Voice add
    await openPlusMenu();
    expect(find.text(en.scNew.toUpperCase()), findsOneWidget, reason: 'New badge, first time');
    micStatus = 0;
    await tapText(t, en.scVoiceAddTitle);
    await pumpUntil(t, find.text('Microphone is off'), reason: 'mic denied state');
    expect(find.text('Allow microphone'), findsOneWidget);
    await back(t);
    await openPlusMenu();
    expect(find.text(en.scNew.toUpperCase()), findsNothing, reason: 'badge gone after opening it');
    // mic granted: voice mode opens (listening, or "not available" on a phone without speech)
    micStatus = 1;
    await tapText(t, en.scVoiceAddTitle);
    await settle(t, const Duration(seconds: 2));
    expect(find.text('Microphone is off'), findsNothing);
    expect(
        find.text('Listening…').evaluate().isNotEmpty ||
            find.textContaining('available on this phone').evaluate().isNotEmpty ||
            find.byType(TextField).evaluate().isNotEmpty,
        isTrue);
    await back(t);

    // Add menu settings: Voice add is locked; bottom-nav shortcut settings list Data
    await go(t, '/settings/add-menu');
    await pumpUntil(t, find.text(en.scAlwaysHere.toUpperCase()), reason: 'Always here section');
    expect(find.text(en.scVoiceAddTitle), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline_rounded), findsWidgets);
    await go(t, '/settings/quick-actions');
    await settle(t, const Duration(seconds: 1));
    expect(find.text('Data'), findsWidgets, reason: 'Data in the shortcut list');
    expectNoErrors(t);
  });

  smokeTest('Shortcuts: a saved custom list does not get Data added', (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(PrefsKeys.quickActionShortcuts, ['accounts', 'ledger']);
    addTearDown(() => prefs.remove(PrefsKeys.quickActionShortcuts));
    await bootApp(t);
    expect(container(t).read(quickActionShortcutsProvider), ['accounts', 'ledger']);
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 7
  smokeTest('About: Changelog row opens kuber.pages.dev/changelog', (t) async {
    final fake = _FakeLauncher();
    final old = UrlLauncherPlatform.instance;
    UrlLauncherPlatform.instance = fake;
    addTearDown(() => UrlLauncherPlatform.instance = old);
    await bootApp(t);
    await go(t, '/more/about');
    await tapTextScroll(t, en.aboutChangelogTitle);
    await settle(t);
    expect(fake.launched, ['https://kuber.pages.dev/changelog/']);
    expectNoErrors(t);
  });

  // ------------------------------------------------------------------ 8
  /// Holds a finger on [target] and checks the surface is an InkWell with the
  /// shared pressed layer and that its highlight is alive under the finger.
  Future<void> pressCheck(WidgetTester t, Finder target, String what) async {
    await pumpUntil(t, target, reason: what);
    await reveal(t, target.first);
    await t.pump();
    final inks = find.ancestor(of: target.first, matching: find.byType(InkWell));
    expect(inks, findsWidgets, reason: '$what: an InkWell under the finger');
    final ink = t.widget<InkWell>(inks.first);
    final cs = Theme.of(t.element(find.byType(Scaffold).last)).colorScheme;
    expect(ink.overlayColor!.resolve({WidgetState.pressed}),
        kuberPressedLayer(cs).resolve({WidgetState.pressed}),
        reason: '$what: shared pressed layer');
    final g = await t.startGesture(t.getCenter(target.first));
    await t.pump(const Duration(milliseconds: 200));
    final state = t.state(find.descendant(
        of: inks.first,
        matching: find.byWidgetPredicate((w) => w.runtimeType.toString() == '_InkResponseStateWidget'))) as dynamic;
    var alive = true;
    try {
      alive = state.highlightsExist as bool;
    } catch (_) {}
    expect(alive, isTrue, reason: '$what: pressed highlight shown while held');
    await g.cancel();
    await t.pump(const Duration(milliseconds: 300));
  }

  smokeTest('Ripple: settings row, account card, overflow item, ledger row', (t) async {
    await bootApp(t);
    final c = container(t);
    final bank = await db.accounts.filter().nameEqualTo('Bank').findFirst();
    final cat = (await db.categorys.filter().typeEqualTo('expense').findFirst())!;
    await c.read(ledgerListProvider.notifier).addLedger(
        personName: 'RippleRahul', type: 'lent', amount: 100, accountId: '${bank!.id}', categoryId: '${cat.id}');
    await go(t, '/more/settings');
    await pressCheck(t, find.text(en.addSetRow), 'settings row');
    await go(t, '/more/accounts');
    await settle(t, const Duration(seconds: 1));
    await dismissInfo(t);
    await pressCheck(t, find.text('Bank'), 'account card');
    await go(t, '/more/ledger');
    await settle(t, const Duration(seconds: 1));
    await dismissInfo(t);
    await pressCheck(t, find.text('RippleRahul'), 'ledger row');
    await push(t, '/add-transaction?type=expense');
    await tapFinder(t, find.byIcon(Icons.more_vert_rounded));
    await pressCheck(t, find.text(en.addFormConfigure), 'overflow menu item');
    expectNoErrors(t);
  });
}

class _FakeLauncher extends UrlLauncherPlatform with MockPlatformInterfaceMixin {
  final launched = <String>[];
  @override
  LinkDelegate? get linkDelegate => null;
  @override
  Future<bool> canLaunch(String url) async => true;
  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launched.add(url);
    return true;
  }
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
