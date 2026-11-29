// Reproduction: the user's real sample through the v7.0.0 importer.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/features/transactions/data/transaction.dart';

import '../../helpers/isar_test_helper.dart';
import 'legacy_data_service.dart';

void main() {
  setUpAll(() async => initialiseIsarForTests());
  test('legacy importer on the user sample', () async {
    final isar = await openTestIsar();
    final text = File('test/v71/csv/fixtures/user_sample.csv').readAsStringSync();
    final r = await LegacyDataService(isar).importData(text);
    final txs = await isar.transactions.where().findAll();
    final byTransfer = <String, int>{};
    for (final t in txs.where((t) => t.isTransfer)) {
      byTransfer.update(t.transferId!, (n) => n + 1, ifAbsent: () => 1);
    }
    // ignore: avoid_print
    print('LEGACY user sample: success=${r.successCount} failed=${r.failureCount} '
        'saved=${txs.length} transferGroupSizes=${byTransfer.values.toList()} '
        'dated-now=${txs.where((t) => DateTime.now().difference(t.createdAt).inHours < 1).length}');
    await closeAndCleanIsar(isar);
  });
}
