import '../data/transaction.dart';

/// v7.1.0 shared helpers for the optional name, linked sources and transfer
/// ids. Pure functions on fields already on the row: no queries, safe in
/// per-row builders.

/// The label shown wherever a transaction name is shown (handoff Part A).
/// - a non-empty (trimmed) name wins;
/// - transfer: "From → To" (falls back to whichever side is known);
/// - expense / income: the category name (a subcategory shows its own name);
/// - category deleted: [expenseLabel] / [incomeLabel].
/// The name is stored empty; this is worked out when shown.
String txnDisplayName(
  Transaction t, {
  String? categoryName,
  String? fromAccountName,
  String? toAccountName,
  required String expenseLabel,
  required String incomeLabel,
}) {
  final name = t.name.trim();
  if (name.isNotEmpty) return name;
  if (t.isTransfer) {
    final from = fromAccountName?.trim() ?? '';
    final to = toAccountName?.trim() ?? '';
    if (from.isNotEmpty && to.isNotEmpty) return '$from → $to';
    if (from.isNotEmpty || to.isNotEmpty) return from.isNotEmpty ? from : to;
  }
  final cat = categoryName?.trim() ?? '';
  if (cat.isNotEmpty) return cat;
  return t.type == 'income' ? incomeLabel : expenseLabel;
}

/// Sources whose transactions are locked in History (handoff Part D).
/// Recurring, manual, SMS, imported, Quick Add and Kuber Notes stay editable.
enum LinkedKind { loan, lent, borrowed, investment }

/// Field-only check (no query). The caller still has to confirm the source
/// exists: a transaction whose source was deleted is treated as normal.
LinkedKind? linkedKindOf(Transaction t) {
  switch (t.linkedRuleType ?? t.sourceType) {
    case 'loan':
      return LinkedKind.loan;
    case 'lent':
      return LinkedKind.lent;
    case 'borrowed':
      return LinkedKind.borrowed;
    case 'investment':
      return LinkedKind.investment;
  }
  return null;
}

/// The id of the owning record (loan / ledger / investment uid).
String? linkedSourceIdOf(Transaction t) => t.linkedRuleId ?? t.sourceId;

int _lastTransferId = 0;

/// A transfer id that is unique within this process. The old
/// `millisecondsSinceEpoch` id repeated when two transfers were created in
/// the same millisecond (CSV import writes many in a tight loop), which glued
/// separate transfers into one 4+ row "pair" (audit A2).
String newTransferId() {
  final now = DateTime.now().millisecondsSinceEpoch;
  _lastTransferId = now > _lastTransferId ? now : _lastTransferId + 1;
  return '$_lastTransferId';
}
