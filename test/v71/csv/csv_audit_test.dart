// Reproduction (audit A2): runs the synthetic 6,500 row file through the
// v7.0.0 importer and records which rows vanish and why, then through the
// new one, which must account for every row.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/services/data_service.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/transactions/data/transaction.dart';

import '../../helpers/isar_test_helper.dart';
import 'legacy_data_service.dart';
import 'synthetic_csv.dart';

void main() {
  setUpAll(() async {
    await initialiseIsarForTests();
    writeSyntheticFixture('test/v71/csv/fixtures');
  });

  late Isar isar;
  setUp(() async => isar = await openTestIsar());
  tearDown(() async => closeAndCleanIsar(isar));

  Future<Map<String, Object>> legacyRun(String csv) async {
    final r = await LegacyDataService(isar).importData(csv);
    final txs = await isar.transactions.where().findAll();
    final byTransfer = <String, int>{};
    for (final t in txs.where((t) => t.isTransfer)) {
      byTransfer.update(t.transferId!, (n) => n + 1, ifAbsent: () => 1);
    }
    final now = DateTime.now();
    return {
      'reportedSuccess': r.successCount,
      'reportedFailed': r.failureCount,
      'error': r.error ?? '',
      'transactionsSaved': txs.length,
      'datedNow': txs.where((t) => now.difference(t.createdAt).inHours < 1).length,
      'transferGroupsOver2Rows': byTransfer.values.where((n) => n > 2).length,
      'accountsNamedEmpty':
          (await isar.accounts.where().findAll()).where((a) => a.name.isEmpty).length,
      'categoriesNamedEmpty':
          (await isar.categorys.where().findAll()).where((c) => c.name.isEmpty).length,
    };
  }

  test('old importer: where the rows go', () async {
    final syn = buildSyntheticCsv();
    expect(syn.rows, 6500);
    final raw = syn.text;
    // (a) the file as exported with a BOM and Title Case headers
    final a = await legacyRun(raw);
    // ignore: avoid_print
    print('LEGACY raw file (BOM + Title Case headers): $a');
    await closeAndCleanIsar(isar);
    isar = await openTestIsar();
    // (b) headers lower-cased, no BOM: the causes that remain
    final lines = raw.substring(1).split('\n');
    lines[0] = lines[0].toLowerCase();
    final b = await legacyRun(lines.join('\n'));
    // ignore: avoid_print
    print('LEGACY headers lower-cased: $b');
    expect((a['transactionsSaved'] as int) < syn.rows, isTrue);
  });

  test('new importer: every row accounted for', () async {
    final syn = buildSyntheticCsv();
    final r = await DataService(isar).importData(syn.text);
    expect(r.error, isNull);
    expect(r.successCount + r.duplicateCount + r.failureCount, syn.rows);
    expect(r.failureCount, syn.expectedFailures.length);
    final txs = await isar.transactions.where().findAll();
    // a transfer row is one row but two saved legs
    expect(txs.length, r.successCount + txs.where((t) => t.isTransfer).length ~/ 2);
    final byTransfer = <String, int>{};
    for (final t in txs.where((t) => t.isTransfer)) {
      byTransfer.update(t.transferId!, (n) => n + 1, ifAbsent: () => 1);
    }
    expect(byTransfer.values.every((n) => n == 2), isTrue);
    expect(File('test/v71/csv/fixtures/synthetic_6500.csv').existsSync(), isTrue);
  });
}
