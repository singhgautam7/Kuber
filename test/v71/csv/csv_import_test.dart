// v7.1.0 CSV import: the user's real sample, account_type, preview edits,
// failed rows round trip, transfer tags, template, performance.
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/services/data_service.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/settings/import/csv_import_core.dart';
import 'package:kuber/features/settings/import/csv_import_engine.dart';
import 'package:kuber/features/tags/data/transaction_tag.dart';
import 'package:kuber/features/transactions/data/transaction.dart';

import '../../helpers/isar_test_helper.dart';
import 'synthetic_csv.dart';

void main() {
  setUpAll(() async => initialiseIsarForTests());

  late Isar isar;
  setUp(() async => isar = await openTestIsar());
  tearDown(() async => closeAndCleanIsar(isar));

  Future<ImportOutcome> run(String csv, {bool skip = false, ImportPlan? plan}) async {
    final parsed = await parseCsvText(csv);
    final p = plan ?? await buildImportPlan(isar, parsed);
    return runCsvImport(isar, p, skipDuplicates: skip);
  }

  test('user sample: 11 == imported + duplicates + failed, then 11 duplicates', () async {
    final text = File('test/v71/csv/fixtures/user_sample.csv').readAsStringSync();
    final parsed = await parseCsvText(text);
    expect(parsed.rows.length, 11);
    final first = await run(text, skip: true);
    // ignore: avoid_print
    print('USER SAMPLE first run: imported=${first.imported} dup=${first.duplicates} '
        'failed=${first.failed.map((r) => '${r.rowNumber}:${r.failure!.code}').toList()}');
    expect(first.imported + first.duplicates + first.failed.length, 11);
    expect(first.failed, isEmpty);
    expect(first.duplicates, 0);
    final txs = await isar.transactions.where().findAll();
    expect(txs.where((t) => t.isTransfer).length, 14); // 7 transfers, 2 legs each
    expect(txs.where((t) => !t.isTransfer).length, 4);
    expect((await isar.accounts.where().findAll()).any((a) => a.name.isEmpty), isFalse);
    expect((await isar.categorys.where().findAll()).any((a) => a.name.isEmpty), isFalse);
    final cred = (await isar.accounts.where().findAll())
        .firstWhere((a) => a.name == 'CRED IndusInd Credit Card');
    expect(cred.isCreditCard, isTrue);
    // Same file again: every row is reported as a duplicate, none missing.
    final second = await run(text, skip: true);
    expect(second.duplicates, 11);
    expect(second.imported, 0);
    expect(second.failed, isEmpty);
    expect(await isar.transactions.count(), txs.length);
  });

  test('duplicates match one to one: a saved tea marks only one of two same-day teas', () async {
    const head = 'date,name,amount,type,category,account\n';
    const tea = '2026-11-02T09:00:00.000,Tea,20,expense,Food,Wallet\n';
    await run(head + tea, skip: true);
    final o = await run(head + tea + tea.replaceFirst('09:00', '17:00'), skip: true);
    expect(o.duplicates, 1);
    expect(o.imported, 1);
    expect(await isar.transactions.count(), 2);
  });

  test('account_type: round trip, old file guessed + marked, unknown warns', () async {
    await run('date,name,amount,type,category,account,account_type\n'
        '2026-01-01,a,10,expense,Food,My Wallet,wallet\n'
        '2026-01-02,b,10,expense,Food,Visa,credit_card\n'
        '2026-01-03,c,10,expense,Food,Overdr,overdraft\n'
        '2026-01-04,d,10,expense,Food,Pocket,cash\n'
        '2026-01-05,e,10,expense,Food,Main,bank\n');
    final out = await DataService(isar).exportData();
    final rows = const CsvDecoder().convert(out['transactions.csv']!.replaceFirst('﻿', ''));
    final h = rows.first.cast<String>();
    expect(h.indexOf('account_type'), h.indexOf('account') + 1);
    final kinds = {for (final r in rows.skip(1)) r[h.indexOf('account')]: r[h.indexOf('account_type')]};
    expect(kinds, {
      'My Wallet': 'wallet', 'Visa': 'credit_card', 'Overdr': 'overdraft',
      'Pocket': 'cash', 'Main': 'bank',
    });

    // old file, no column: guess + marked
    final parsed = parseCsvForImport('date,name,amount,type,account\n'
        '2026-01-01,a,1,expense,SBI Card Elite\n'
        '2026-01-01,a,1,expense,PhonePe\n'
        '2026-01-01,a,1,expense,Plain\n');
    expect(parsed.hasAccountTypeColumn, isFalse);
    expect(guessAccountKind('SBI Card Elite').kind, AccountKind.creditCard);
    expect(guessAccountKind('PhonePe').kind, AccountKind.wallet);
    final plan = await buildImportPlan(isar, parsed);
    expect(plan.accounts.every((a) => a.guessed), isTrue);

    // unknown value: warning, import goes through
    final o = await run('date,name,amount,type,account,account_type\n'
        '2026-02-01,a,1,expense,Zed Card,spaceship\n');
    expect(o.imported, 1);
    expect(o.warnings.length, 1);
    expect(o.failed, isEmpty);
  });

  test('template has the account_type column', () {
    expect(DataService(isar).templateCsv(), contains('account_type'));
  });

  test('preview edits apply; nothing saved before confirm', () async {
    final parsed = await parseCsvText('date,name,amount,type,account\n'
        '2026-01-01,a,1,expense,Newbie\n');
    var plan = await buildImportPlan(isar, parsed);
    expect(await isar.accounts.count(), 0);
    expect(await isar.transactions.count(), 0);
    plan = plan.withAccount(plan.accounts.single
        .copyWith(kind: AccountKind.creditCard, guessed: false));
    expect(await isar.accounts.count(), 0);
    await runCsvImport(isar, plan);
    final a = (await isar.accounts.where().findAll()).single;
    expect(a.name, 'Newbie');
    expect(a.isCreditCard, isTrue);

    // match to an existing account
    final p2 = await buildImportPlan(
        isar, await parseCsvText('date,name,amount,type,account\n2026-01-02,b,1,expense,Other\n'));
    final m = p2.withAccount(p2.accounts.single
        .copyWith(matchId: a.id, matchName: a.name, autoMatched: false));
    await runCsvImport(isar, m);
    expect(await isar.accounts.count(), 1);
    expect(await isar.transactions.count(), 2);
  });

  test('failed rows file: original columns + failure_reason, fix and reimport', () async {
    const src = 'date,name,amount,type,category,account\n'
        'not a date,x,10,expense,Food,Cash\n'
        '2026-03-01,y,abc,expense,Food,Cash\n'
        '2026-03-02,z,5,expense,Food,Cash\n';
    final parsed = await parseCsvText(src);
    final o = await run(src);
    expect(o.imported, 1);
    expect(o.failed.length, 2);
    final failedCsv = buildFailedRowsCsv(parsed.headers, o.failed);
    final rows = const CsvDecoder().convert(failedCsv);
    expect(rows.first,
        [...parsed.headers, 'failure_reason']);
    expect(rows[1].last, 'date_unrecognised');
    expect(rows[2].last, 'amount_invalid');
    // fix it
    final fixed = failedCsv
        .replaceFirst('not a date', '2026-03-03')
        .replaceFirst('abc', '12');
    final again = await run(fixed);
    expect(again.imported, 2);
    expect(again.failed, isEmpty);
    expect(await isar.transactions.count(), 3);
  });

  test('transfer tags survive export then import', () async {
    await run('date,name,amount,type,account,from_account,to_account,tags\n'
        '2026-01-01,,100,transfer,A,A,B,trip|family\n');
    final out = (await DataService(isar).exportData())['transactions.csv']!;
    await closeAndCleanIsar(isar);
    isar = await openTestIsar();
    final r = await run(out);
    expect(r.failed, isEmpty);
    expect(r.imported, 1);
    final tagged = await isar.transactionTags.count();
    expect(tagged, 2);
    final txs = await isar.transactions.where().findAll();
    expect(txs.length, 2); // one transfer, two legs
    expect(txs.map((t) => t.transferId).toSet().length, 1);
  });

  for (final n in [6500, 20000]) {
    test('performance $n rows', () async {
      final csv = buildSyntheticCsv(rows: n).text;
      final sw = Stopwatch()..start();
      final o = await run(csv);
      sw.stop();
      // ignore: avoid_print
      print('PERF $n rows: ${sw.elapsedMilliseconds} ms, imported=${o.imported} '
          'failed=${o.failed.length}, maxRss=${(ProcessInfo.maxRss / 1048576).round()} MB');
      expect(o.imported + o.failed.length + o.duplicates, n);
    }, timeout: const Timeout(Duration(minutes: 5)));
  }
}
