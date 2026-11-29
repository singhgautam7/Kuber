// v7.1.0 Part D: the details sheet of a transaction owned by a loan, ledger
// entry or investment: banner, locks, why sheet, coming back from the source.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/shared/widgets/transaction_detail_sheet.dart';

import 'linked_harness.dart';

Widget _home({Transaction? txn}) => Consumer(
      builder: (context, ref, _) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () => showTransactionDetailSheet(context, ref, txn!),
            child: const Text('open'),
          ),
        ),
      ),
    );

Future<ProviderContainer> _open(WidgetTester t, Transaction txn) async {
  final c = await pumpLinked(t, _home(txn: txn));
  await t.tap(find.text('open'));
  await settle(t);
  return c;
}

final _lock = find.byIcon(Icons.lock_outline_rounded);

void main() {
  setUpAll(linkedSetUpAll);
  setUp(linkedSetUp);
  tearDown(linkedTearDown);

  for (final (name, make, banner, button, why) in <(
    String,
    Transaction Function(),
    String,
    String,
    String
  )>[
    ('loan', loanTxn, 'Part of Home loan', 'Show in Home loan', 'This payment belongs to Home loan.'),
    ('lent', lentTxn, 'Part of a ledger entry', 'Show ledger entry', 'This money lent belongs to the ledger entry with Rahul.'),
    ('borrowed', borrowedTxn, 'Part of a ledger entry', 'Show ledger entry', 'This money borrowed belongs to the ledger entry with Priya.'),
    ('investment', invTxn, 'Part of Nifty 50 Index Fund', 'Show in Nifty 50 Index Fund', 'This contribution belongs to Nifty 50 Index Fund.'),
  ]) {
    testWidgets('$name: banner, locks and why sheet', (t) async {
      await _open(t, make());
      expect(find.text(banner), findsOneWidget);
      expect(find.text(button), findsOneWidget);
      // amount, date, account, type
      expect(_lock, findsNWidgets(4));
      // the v7.0.0-b link is gone for these sources
      expect(find.textContaining("From "), findsNothing);

      await t.tap(find.text('Delete'));
      await settle(t);
      expect(find.textContaining('Delete this in'), findsOneWidget);
      expect(find.textContaining(why), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text(button), findsNWidgets(2)); // banner + why sheet

      await t.tap(find.text('Cancel'));
      await settle(t);
      expect(find.textContaining('Delete this in'), findsNothing);
      // the transaction sheet stays
      expect(find.text(banner), findsOneWidget);
    });
  }

  testWidgets('tapping a locked value explains which field', (t) async {
    await _open(t, loanTxn());
    await t.tap(find.text('Account').first);
    await settle(t);
    expect(find.text('Change this in Home loan'), findsOneWidget);
    expect(
        find.textContaining('You tried to change: Account.'), findsOneWidget);
  });

  testWidgets('source gone: a normal, editable transaction', (t) async {
    var deleted = 0;
    await pumpLinked(
        t,
        Consumer(
          builder: (context, ref, _) => Scaffold(
            body: TransactionDetailSheet(
              transaction: loanTxn(id: 'gone'),
              onEdit: () {},
              onDelete: () => deleted++,
            ),
          ),
        ));
    await settle(t);
    expect(find.text('Part of Home loan'), findsNothing);
    expect(_lock, findsNothing);
    expect(find.text('Was part of a deleted loan'), findsOneWidget);
    await t.tap(find.text('Delete'));
    await settle(t);
    expect(deleted, 1);
  });

  testWidgets('a manual transaction stays editable', (t) async {
    await _open(t, makeTransactionPlain());
    expect(_lock, findsNothing);
    expect(find.textContaining('Part of'), findsNothing);
    // Drop the tree so its Isar watchers end before the database closes.
    await t.pumpWidget(const SizedBox());
    await settle(t);
  });

  testWidgets('back from the source: values update in place', (t) async {
    final txn = lentTxn();
    final id = await t.runAsync(() => putTxn(txn));
    txn.id = id!;
    await _open(t, txn);
    expect(find.text('Updated from the ledger'), findsNothing);
    final fresh = (await t.runAsync(() => linkedIsar.transactions.get(id)))!
      ..amount = 3100;
    await t.runAsync(() => putTxn(fresh));
    await settle(t, rounds: 8);
    expect(find.textContaining('3,100'), findsWidgets);
    expect(find.text('Updated from the ledger'), findsOneWidget);
    // the tint leaves after 2 s, the line stays while the sheet is open
    await t.pump(const Duration(seconds: 3));
    expect(find.text('Updated from the ledger'), findsOneWidget);
  });

  testWidgets('the source deleted it: sheet closes, snackbar says so', (t) async {
    final txn = lentTxn();
    final id = await t.runAsync(() => putTxn(txn));
    txn.id = id!;
    await _open(t, txn);
    await t.runAsync(() => linkedIsar.writeTxn(() => linkedIsar.transactions.delete(id)));
    await settle(t, rounds: 8);
    expect(find.text('Part of a ledger entry'), findsNothing);
    expect(find.text('This entry was removed from the ledger'), findsOneWidget);
    await t.pump(const Duration(seconds: 8));
  });
}

Transaction makeTransactionPlain() => loanTxn()
  ..linkedRuleType = null
  ..linkedRuleId = null
  ..sourceType = null
  ..sourceId = null;
