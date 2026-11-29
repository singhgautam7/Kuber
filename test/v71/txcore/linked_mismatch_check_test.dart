import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/services/linked_mismatch_check.dart';

import '../../helpers/isar_test_helper.dart';
import '../../helpers/test_factories.dart';

void main() {
  late Isar isar;
  setUpAll(initialiseIsarForTests);
  setUp(() async => isar = await openTestIsar());
  tearDown(() => closeAndCleanIsar(isar));

  test('finds planted mismatches and changes nothing', () async {
    late int okId, badId, orphanId;
    await isar.writeTxn(() async {
      await isar.ledgers.put(makeLedger(uid: 'L1', originalAmount: 500));
      okId = await isar.transactions.put(makeTransaction(
          name: 'Lent to A', amount: 500, linkedRuleId: 'L1', linkedRuleType: 'lent'));
      badId = await isar.transactions.put(makeTransaction(
          name: 'Lent to A', amount: 450, linkedRuleId: 'L1', linkedRuleType: 'lent'));
      orphanId = await isar.transactions.put(makeTransaction(
          linkedRuleId: 'gone', linkedRuleType: 'loan'));
      await isar.transactions.put(makeTransaction());
    });
    final before = await isar.transactions.where().findAll();
    final found = await checkLinkedTransactions(isar);
    expect(found.map((m) => (m.txnId, m.field)).toSet(),
        {(badId, 'amount'), (orphanId, 'source')});
    expect(found.any((m) => m.txnId == okId), isFalse);
    final after = await isar.transactions.where().findAll();
    expect(after.length, before.length);
    expect([for (final t in after) t.toMap().toString()],
        [for (final t in before) t.toMap().toString()]);
  });
}
