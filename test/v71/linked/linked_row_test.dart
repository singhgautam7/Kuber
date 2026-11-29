// v7.1.0 Part D: History rows. Link icon, the optional-name fallback, and the
// swipe on a linked row (never deletes, says where to change it).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/recurring/providers/recurring_provider.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/widgets/transaction_row.dart';

import '../../helpers/test_factories.dart';
import 'linked_harness.dart';

class _SwipeActions extends SettingsNotifier {
  @override
  Future<SettingsState> build() async =>
      const SettingsState(swipeMode: SwipeMode.performActions);
}

final _fmt = AppFormatter();
final _hdfc = makeAccount(id: 1, name: 'HDFC Bank');
final _cash = makeAccount(id: 2, name: 'Cash');
final _dining = makeCategory(id: 5, name: 'Dining');
final _salary = makeCategory(id: 6, name: 'Salary', type: 'income');

Widget _card(List<Transaction> list,
        {void Function(Transaction)? onDelete,
        Map<int, String> pairs = const {}}) =>
    SingleChildScrollView(
      child: TransactionDayCard(
        transactions: list,
        onDelete: onDelete ?? (_) {},
        onTap: (_) {},
        onEdit: (_) {},
        formatter: _fmt,
        categoryMap: {5: _dining, 6: _salary},
        accountMap: {1: _hdfc, 2: _cash},
        transferPairAccountId: pairs,
      ),
    );

Future<void> _show(WidgetTester t, Widget home, {bool swipe = false}) async {
  final c = ProviderContainer(overrides: [
    isarProvider.overrideWithValue(linkedIsar),
    loanListProvider.overrideWith(FakeLoans.new),
    investmentListProvider.overrideWith(FakeInvs.new),
    recurringListProvider.overrideWith(FakeRules.new),
    if (swipe) settingsProvider.overrideWith(_SwipeActions.new),
  ]);
  await pumpLinked(t, Scaffold(body: home), container: c);
  await settle(t);
}

void main() {
  setUpAll(linkedSetUpAll);
  setUp(linkedSetUp);
  tearDown(linkedTearDown);

  testWidgets('link icon only on linked rows', (t) async {
    await _show(t, _card([loanTxn()..id = 1, makeTransaction(id: 2, name: 'Tea')]));
    expect(find.byIcon(Icons.link_rounded), findsOneWidget);
  });

  group('nameless rows show the fallback', () {
    for (final (label, txn, _, expected) in <(String, Transaction, bool, String)>[
      ('expense', makeTransaction(id: 1, name: '', categoryId: '5', accountId: '1'), true, 'Dining'),
      ('income', makeTransaction(id: 1, name: '  ', type: 'income', categoryId: '6'), true, 'Salary'),
      ('deleted category, expense', makeTransaction(id: 1, name: '', categoryId: '99'), true, 'Expense'),
      ('deleted category, income', makeTransaction(id: 1, name: '', type: 'income', categoryId: '99'), true, 'Income'),
      ('named stays', makeTransaction(id: 1, name: 'Tea with Ravi', categoryId: '5'), true, 'Tea with Ravi'),
    ]) {
      testWidgets(label, (t) async {
        await _show(t, _card([txn]));
        expect(find.text(expected), findsOneWidget);
      });
    }

    testWidgets('transfer: From to To', (t) async {
      await _show(
          t,
          _card([
            makeTransaction(
                id: 1, name: '', accountId: '1', isTransfer: true, transferId: 'x')
          ], pairs: {1: '2'}));
      expect(find.text('HDFC Bank → Cash'), findsOneWidget);
    });
  });

  group('swipe to delete', () {
    testWidgets('a linked row never deletes: springs back, says where',
        (t) async {
      final deleted = <int>[];
      await _show(
          t, _card([loanTxn()..id = 1], onDelete: (x) => deleted.add(x.id)),
          swipe: true);
      await t.fling(find.byType(TransactionRow), const Offset(-400, 0), 1500);
      await settle(t);
      expect(deleted, isEmpty);
      expect(find.byType(TransactionRow), findsOneWidget);
      expect(find.text('Linked to Home loan. Change it there.'), findsOneWidget);
      expect(find.text('Show'), findsOneWidget);
      await t.pump(const Duration(seconds: 8));
    });

    testWidgets('a normal row deletes as before', (t) async {
      final deleted = <int>[];
      await _show(
          t,
          _card([makeTransaction(id: 2, name: 'Tea')],
              onDelete: (x) => deleted.add(x.id)),
          swipe: true);
      await t.fling(find.byType(TransactionRow), const Offset(-400, 0), 1500);
      await settle(t);
      expect(deleted, [2]);
    });

    testWidgets('a linked row whose source is gone deletes', (t) async {
      final deleted = <int>[];
      await _show(
          t,
          _card([loanTxn(id: 'gone')..id = 3],
              onDelete: (x) => deleted.add(x.id)),
          swipe: true);
      await t.fling(find.byType(TransactionRow), const Offset(-400, 0), 1500);
      await settle(t);
      expect(deleted, [3]);
    });
  });
}
