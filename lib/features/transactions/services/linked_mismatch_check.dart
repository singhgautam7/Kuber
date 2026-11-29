import 'package:isar_community/isar.dart';

import '../../investments/data/investment.dart';
import '../../ledger/data/ledger.dart';
import '../../loans/data/loan.dart';
import '../data/transaction.dart';
import '../helpers/transaction_display.dart';

/// One linked transaction that disagrees with its source (v7.1.0 A5).
class LinkedMismatch {
  final int txnId;
  final LinkedKind kind;
  final String? sourceId;
  final String field;
  final String txnValue;
  final String sourceValue;
  const LinkedMismatch(this.txnId, this.kind, this.sourceId, this.field,
      this.txnValue, this.sourceValue);

  @override
  String toString() =>
      '#$txnId ${kind.name} $sourceId: $field txn=$txnValue source=$sourceValue';
}

/// Debug-only, read-only. Lists linked transactions that point to a missing
/// source or disagree with it. Writes nothing. Checked: missing source (all
/// kinds); ledger initial txn amount / account / type vs the Ledger;
/// investment withdrawal txn amount / account vs its Withdrawal entry.
/// ponytail: loan EMI amounts are not compared (edited splits, pre-EMI and
/// extra payments make "the EMI for that occurrence" non-trivial); add when
/// the loan engine exposes a cheap per-occurrence lookup.
Future<List<LinkedMismatch>> checkLinkedTransactions(Isar isar) async {
  final out = <LinkedMismatch>[];
  final txns = await isar.transactions.where().findAll();
  final loans = {for (final l in await isar.loans.where().findAll()) l.uid: l};
  final ledgers = {
    for (final l in await isar.ledgers.where().findAll()) l.uid: l,
  };
  final invs = {
    for (final i in await isar.investments.where().findAll()) i.uid: i,
  };

  for (final t in txns) {
    final kind = linkedKindOf(t);
    if (kind == null) continue;
    final sid = linkedSourceIdOf(t);
    void add(String f, Object a, Object b) =>
        out.add(LinkedMismatch(t.id, kind, sid, f, '$a', '$b'));

    switch (kind) {
      case LinkedKind.loan:
        if (!loans.containsKey(sid)) add('source', 'present', 'missing');
      case LinkedKind.lent:
      case LinkedKind.borrowed:
        final l = ledgers[sid];
        if (l == null) {
          add('source', 'present', 'missing');
          break;
        }
        final n = t.name.toLowerCase();
        if (!(n.startsWith('lent to') || n.startsWith('borrowed from'))) break;
        if (t.amount != l.originalAmount) {
          add('amount', t.amount, l.originalAmount);
        }
        if (t.accountId != l.accountId) add('account', t.accountId, l.accountId);
        final type = l.type == 'lent' ? 'expense' : 'income';
        if (t.type != type) add('type', t.type, type);
      case LinkedKind.investment:
        final i = invs[sid];
        if (i == null) {
          add('source', 'present', 'missing');
          break;
        }
        if (t.subType == TxnSubType.investmentReturn) {
          final w = i.withdrawals.where((w) => w.transactionId == t.id);
          if (w.isEmpty) {
            add('withdrawal', 'present', 'missing');
          } else {
            if (t.amount != w.first.received) {
              add('amount', t.amount, w.first.received);
            }
            if (w.first.accountId != null && t.accountId != w.first.accountId) {
              add('account', t.accountId, w.first.accountId!);
            }
          }
        }
    }
  }
  return out;
}
