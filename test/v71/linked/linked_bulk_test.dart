// v7.1.0 Part D: multi-select bulk delete skips rows owned by a loan, ledger
// entry or investment, and says so.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/services/attachment_service.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/recurring/providers/recurring_provider.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/features/transactions/screens/transaction_list_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mock_repositories.dart';
import '../../helpers/test_factories.dart';
import 'linked_harness.dart';

Future<(ProviderContainer, List<int>, List<int>)> _open(
    WidgetTester t, {required bool onlyLinked}) async {
  final att = MockAttachmentService();
  when(() => att.deleteAllForTransaction(any())).thenAnswer((_) async {});
  final c = ProviderContainer(overrides: [
    isarProvider.overrideWithValue(linkedIsar),
    loanListProvider.overrideWith(FakeLoans.new),
    investmentListProvider.overrideWith(FakeInvs.new),
    recurringListProvider.overrideWith(FakeRules.new),
    attachmentServiceProvider.overrideWithValue(att),
  ]);
  final normal = <int>[], linked = <int>[];
  await t.runAsync(() async {
    for (var i = 0; i < 3; i++) {
      normal.add(await putTxn(makeTransaction(name: 'Tea $i')));
    }
    for (var i = 0; i < 2; i++) {
      linked.add(await putTxn(lentTxn()));
    }
    await c.read(ledgerListProvider.future);
    await c.read(transactionListProvider.future);
  });
  final ids = onlyLinked ? linked : [...normal, ...linked];
  await pumpLinked(
    t,
    Consumer(
      builder: (context, ref, _) => Scaffold(
        body: TextButton(
          onPressed: () => confirmDeleteSelection(context, ref, ids.toSet()),
          child: const Text('go'),
        ),
      ),
    ),
    container: c,
  );
  await t.tap(find.text('go'));
  await settle(t);
  return (c, normal, linked);
}

Future<int> _count(WidgetTester t) async =>
    (await t.runAsync(() => linkedIsar.transactions.count()))!;

void main() {
  setUpAll(linkedSetUpAll);
  setUp(linkedSetUp);
  tearDown(linkedTearDown);

  testWidgets('skips linked rows, counts them, Undo brings the rest back',
      (t) async {
    await _open(t, onlyLinked: false);
    expect(find.text('Delete 3 transactions?'), findsOneWidget);
    expect(
        find.text('2 linked transactions are skipped. Change those from their loan or ledger entry.'),
        findsOneWidget);
    await t.tap(find.text("Delete 3"));
    await settle(t, rounds: 30);
    expect(find.text('3 deleted. 2 linked transactions skipped.'), findsOneWidget);
    expect(await _count(t), 2);
    await t.pump(const Duration(seconds: 1));
    await t.tap(find.text('UNDO'));
    await settle(t, rounds: 40);
    expect(await _count(t), 5);
    await t.pump(const Duration(seconds: 8));
  });

  testWidgets('only linked rows selected: nothing to delete', (t) async {
    await _open(t, onlyLinked: true);
    expect(find.text('Nothing to delete'), findsOneWidget);
    expect(
        find.text('All 2 selected transactions belong to a loan or the ledger. Change them there.'),
        findsOneWidget);
    await t.tap(find.text('OK'));
    await settle(t);
    expect(await _count(t), 5);
  });
}
