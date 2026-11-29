import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/services/attachment_service.dart';
import 'package:kuber/core/services/json_backup_service.dart';
import 'package:kuber/features/tags/data/transaction_tag.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/data/transaction_repository.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/isar_test_helper.dart';
import '../../helpers/mock_repositories.dart';

Future<List<int>> tagsOf(Isar isar, int txnId) async => [
      for (final l in await isar.transactionTags
          .where()
          .transactionIdEqualTo(txnId)
          .findAll())
        l.tagId,
    ]..sort();

void main() {
  late Isar isar;
  late TransactionRepository repo;
  late ProviderContainer c;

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
  });
  tearDown(() async {
    c.dispose();
    await closeAndCleanIsar(isar);
  });

  Future<List<int>> save({List<int> tags = const [1, 2]}) => c
      .read(transactionListProvider.notifier)
      .saveTransfer(
          fromAccountId: '1',
          toAccountId: '2',
          amount: 50,
          createdAt: DateTime(2026, 1, 1),
          tagIds: tags);

  test('saved transfer keeps its tags on the expense leg', () async {
    final ids = await save();
    expect(await tagsOf(isar, ids[0]), [1, 2]);
    expect(await tagsOf(isar, ids[1]), isEmpty);
    expect((await isar.transactions.get(ids[0]))!.type, 'expense');
  });

  test('edit: null keeps tags, a list replaces them', () async {
    final n = c.read(transactionListProvider.notifier);
    var ids = await save();
    ids = await n.updateTransfer(
        id: ids[0],
        fromAccountId: '1',
        toAccountId: '3',
        amount: 60,
        createdAt: DateTime(2026, 1, 2));
    expect(await tagsOf(isar, ids[0]), [1, 2]);
    ids = await n.updateTransfer(
        id: ids[1],
        fromAccountId: '1',
        toAccountId: '3',
        amount: 60,
        createdAt: DateTime(2026, 1, 2),
        tagIds: [3]);
    expect(await tagsOf(isar, ids[0]), [3]);
    expect(await isar.transactionTags.count(), 1, reason: 'no orphans');
    expect(await isar.transactions.count(), 2);
  });

  test('delete pair leaves no junction rows; undo restores tags', () async {
    final n = c.read(transactionListProvider.notifier);
    final ids = await save();
    final from = (await isar.transactions.get(ids[0]))!;
    await n.delete(ids[1]);
    expect(await isar.transactionTags.count(), 0);
    expect(await isar.transactions.count(), 0);
    await n.restore(from);
    expect(await tagsOf(isar, ids[0]), [1, 2]);
  });

  test('single delete + bulk delete clear tags, undo restores', () async {
    final n = c.read(transactionListProvider.notifier);
    final a = makeTxn();
    final id = await repo.save(a);
    await repo.save(makeTxn());
    await isar.writeTxn(() => isar.transactionTags.put(TransactionTag()
      ..transactionId = id
      ..tagId = 7));
    await n.delete(id);
    expect(await isar.transactionTags.count(), 0);
    await n.restore(a);
    expect(await tagsOf(isar, id), [7]);
    final r = await n.deleteMany([id]);
    expect(r.deleted, 1);
    expect(await isar.transactionTags.count(), 0);
  });

  test('JSON backup round trip keeps transfer tags', () async {
    final ids = await save();
    final json = await JsonBackupService().exportJson(isar);
    final fresh = await openTestIsar();
    addTearDown(() => closeAndCleanIsar(fresh));
    final r = await JsonBackupService().importJson(fresh, json);
    expect(r.error, isNull);
    expect(await tagsOf(fresh, ids[0]), [1, 2]);
  });
}

Transaction makeTxn() => Transaction()
  ..name = 'x'
  ..nameLower = 'x'
  ..amount = 10
  ..type = 'expense'
  ..categoryId = '1'
  ..accountId = '1'
  ..createdAt = DateTime(2026, 1, 1)
  ..updatedAt = DateTime(2026, 1, 1);
