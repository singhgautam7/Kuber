// A4: editing a ledger entry whose opening "Lent to" row was deleted must not
// rewrite a payment row (the old fallback did) and must not throw.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/attachment_service.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/data/transaction_repository.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/features/tutorial/providers/tutorial_sandbox_provider.dart';

import '../../helpers/isar_test_helper.dart';
import '../../helpers/mock_repositories.dart';
import '../../helpers/test_factories.dart';

void main() {
  setUpAll(initialiseIsarForTests);

  test('ledger edit with no opening row leaves payments alone', () async {
    final isar = await openTestIsar();
    final repo = TransactionRepository(isar);
    final c = ProviderContainer(overrides: [
      tutorialAwareIsarProvider.overrideWithValue(isar),
      transactionRepositoryProvider.overrideWithValue(repo),
      attachmentServiceProvider.overrideWithValue(MockAttachmentService()),
    ]);
    addTearDown(() async {
      c.dispose();
      await closeAndCleanIsar(isar);
    });
    final ledger = makeLedger(uid: 'L1');
    await isar.writeTxn(() => isar.ledgers.put(ledger));
    final paymentId = await repo.save(makeTransaction(
        name: 'Payment - Raj', amount: 300, linkedRuleId: 'L1', linkedRuleType: 'lent'));

    await c.read(ledgerListProvider.future);
    await c.read(ledgerListProvider.notifier).updateLedger(
        ledger: ledger, personName: 'Raj', amount: 9999, accountId: '1', categoryId: '1');

    final payment = (await isar.transactions.get(paymentId))!;
    expect(payment.amount, 300);
    expect(payment.name, 'Payment - Raj');
    expect((await isar.ledgers.get(ledger.id))!.originalAmount, 9999);
  });
}
