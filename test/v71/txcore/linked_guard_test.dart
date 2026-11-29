import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/services/attachment_service.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/data/transaction_repository.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/isar_test_helper.dart';
import '../../helpers/mock_repositories.dart';
import '../../helpers/test_factories.dart';

void main() {
  late Isar isar;
  late TransactionRepository repo;
  late ProviderContainer c;
  late Transaction linked;
  late int linkedId;

  setUpAll(initialiseIsarForTests);

  setUp(() async {
    isar = await openTestIsar();
    repo = TransactionRepository(isar);
    final att = MockAttachmentService();
    when(() => att.deleteAllForTransaction(any())).thenAnswer((_) async {});
    c = ProviderContainer(overrides: [
      transactionRepositoryProvider.overrideWithValue(repo),
      attachmentServiceProvider.overrideWithValue(att),
    ]);
    await isar.writeTxn(() => isar.ledgers.put(makeLedger(uid: 'L1')));
    linked = makeTransaction(
        name: 'Lent to Raj', linkedRuleId: 'L1', linkedRuleType: 'lent');
    linkedId = await repo.save(linked);
  });
  tearDown(() async {
    c.dispose();
    await closeAndCleanIsar(isar);
  });

  Future<Transaction> fresh() async => (await isar.transactions.get(linkedId))!;

  test('locked fields cannot change via repo or provider', () async {
    final edits = <void Function(Transaction)>[
      (t) => t.amount = 5,
      (t) => t.createdAt = DateTime(2020),
      (t) => t.accountId = '9',
      (t) => t.type = 'income',
      (t) => t.isTransfer = true,
      (t) => t.linkedRuleId = 'other',
    ];
    for (final e in edits) {
      final t = await fresh();
      e(t);
      await expectLater(repo.save(t),
          throwsA(isA<LinkedTransactionLockedException>()));
      await expectLater(
          c.read(transactionListProvider.notifier).updateTransaction(t),
          throwsA(isA<LinkedTransactionLockedException>()));
    }
    expect((await fresh()).amount, 100);
  });

  test('note, tags-free fields, name and category can change', () async {
    final t = await fresh()
      ..notes = 'hi'
      ..name = 'renamed'
      ..categoryId = '4';
    await repo.save(t);
    final s = await fresh();
    expect([s.notes, s.name, s.categoryId], ['hi', 'renamed', '4']);
  });

  test('owner can change locked fields', () async {
    final t = await fresh()..amount = 5;
    await c.read(transactionListProvider.notifier).updateTransaction(t, owner: true);
    expect((await fresh()).amount, 5);
  });

  test('delete / bulk delete refuse linked rows', () async {
    final n = c.read(transactionListProvider.notifier);
    await expectLater(
        n.delete(linkedId), throwsA(isA<LinkedTransactionLockedException>()));
    final plain = await repo.save(makeTransaction());
    final r = await n.deleteMany([linkedId, plain]);
    expect((r.deleted, r.skippedLinked), (1, 1));
    expect(await isar.transactions.count(), 1);
    expect(await repo.deleteByIds([linkedId]), [linkedId]);
    final r2 = await n.deleteMany([linkedId], owner: true);
    expect(r2.deleted, 1);
  });

  test('source deleted: row is fully editable and deletable', () async {
    await isar.writeTxn(() => isar.ledgers.clear());
    final t = await fresh()..amount = 7;
    await repo.save(t);
    expect((await fresh()).amount, 7);
    await c.read(transactionListProvider.notifier).delete(linkedId);
    expect(await isar.transactions.count(), 0);
  });
}
