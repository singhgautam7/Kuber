import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/motion/motion.dart' show kuberSheetStyle;
import '../../../../core/utils/l10n_ext.dart';
import '../../../../shared/widgets/timed_snackbar.dart' show showKuberSnackBar;
import '../../../accounts/providers/account_provider.dart';
import '../../../investments/providers/investment_provider.dart';
import '../../../investments/widgets/holding_sheet.dart';
import '../../../ledger/providers/ledger_provider.dart';
import '../../../ledger/widgets/ledger_detail_sheet.dart';
import '../../../loans/providers/loan_provider.dart';
import '../../../loans/widgets/loan_sheet.dart';
import '../../data/transaction.dart';
import '../../helpers/transaction_display.dart';
import '../../providers/transaction_provider.dart';

export 'linked_widgets.dart';

/// v7.1.0 Part D: the loan / ledger entry / investment that owns a
/// transaction, as the banner, the locks and the why sheet need it.
class LinkedSourceInfo {
  const LinkedSourceInfo({
    required this.kind,
    required this.sourceId,
    required this.name,
    this.context,
  });
  final LinkedKind kind;

  /// The owning record's uid.
  final String sourceId;

  /// Loan / investment name, or the person's name for a ledger entry.
  final String name;

  /// Cheap context line under the banner title (no query), or null.
  final String? context;

  bool get isLedger => kind == LinkedKind.lent || kind == LinkedKind.borrowed;
}

/// Names of every loan / ledger entry / investment, built once from the
/// already-cached list providers. No per-row query: [infoFor] is a few map
/// lookups. A list that is still loading yields [AsyncLoading] (treated as
/// locked by callers); a missing id in a loaded list means the source is
/// gone, so the transaction is a normal one.
class LinkedLookup {
  const LinkedLookup({this.loans, this.ledgers, this.investments, this.accounts});
  final Map<String, String>? loans;
  final Map<String, String>? ledgers;
  final Map<String, String>? investments;
  final Map<int, String>? accounts;

  AsyncValue<LinkedSourceInfo?> infoFor(Transaction t) {
    final kind = linkedKindOf(t);
    final id = linkedSourceIdOf(t);
    if (kind == null || id == null) return const AsyncData(null);
    final names = switch (kind) {
      LinkedKind.loan => loans,
      LinkedKind.lent || LinkedKind.borrowed => ledgers,
      LinkedKind.investment => investments,
    };
    if (names == null) return const AsyncLoading();
    final name = names[id];
    if (name == null) return const AsyncData(null);
    final account = accounts?[int.tryParse(t.accountId)];
    return AsyncData(LinkedSourceInfo(
      kind: kind,
      sourceId: id,
      name: name,
      // ponytail: account only; "EMI 14 of 240" needs the loan engine, add when wanted.
      context: kind == LinkedKind.lent || kind == LinkedKind.borrowed
          ? (t.name.trim().isEmpty ? null : t.name.trim())
          : account,
    ));
  }

  /// Locked right now: linked and the source exists (or is not loaded yet).
  bool isLocked(Transaction t) {
    final a = infoFor(t);
    return a.isLoading || a.valueOrNull != null;
  }
}

Map<String, String>? _names<T>(
        AsyncValue<List<T>> a, String Function(T) uid, String Function(T) name) =>
    a.hasValue
        ? {for (final x in a.requireValue) uid(x): name(x)}
        : (a.hasError ? const {} : null);

final linkedLookupProvider = Provider<LinkedLookup>((ref) {
  final accounts = ref.watch(allAccountsProvider).valueOrNull;
  return LinkedLookup(
    loans: _names(ref.watch(loanListProvider), (l) => l.uid, (l) => l.name),
    ledgers:
        _names(ref.watch(ledgerListProvider), (l) => l.uid, (l) => l.personName),
    investments: _names(
        ref.watch(investmentListProvider), (l) => l.uid, (l) => l.name),
    accounts: accounts == null ? null : {for (final a in accounts) a.id: a.name},
  );
});

/// null value = not linked, or the source no longer exists (fully editable).
final linkedSourceInfoProvider = Provider.autoDispose
    .family<AsyncValue<LinkedSourceInfo?>, Transaction>(
        (ref, t) => ref.watch(linkedLookupProvider).infoFor(t));

/// The transaction with [id], re-emitted on every change; null once it is
/// deleted. The details sheet and the edit page listen to it to react when
/// the source (loan, ledger, investment) changes or removes the row.
final transactionWatchProvider =
    StreamProvider.autoDispose.family<Transaction?, int>((ref, id) =>
        ref.watch(transactionRepositoryProvider).watchById(id));

/// "Show in Home loan" / "Show ledger entry".
String linkedShowLabel(BuildContext context, LinkedSourceInfo info) =>
    info.isLedger
        ? context.l10n.linkedShowLedger
        : context.l10n.linkedShowIn(info.name);

/// How the source is named in sentences: the loan or investment name, or
/// "the ledger".
String linkedSourceName(BuildContext context, LinkedSourceInfo info) =>
    info.isLedger ? context.l10n.linkedTheLedger : info.name;

/// Opens the source's existing sheet on top of the current page.
Future<void> openLinkedSource(
    BuildContext context, WidgetRef ref, LinkedSourceInfo info) async {
  // The lists are cached by the time a banner shows (the lookup needs them),
  // so each `.future` returns at once; it only waits in a load race.
  switch (info.kind) {
    case LinkedKind.loan:
      final loan = (await ref.read(loanListProvider.future))
          .where((x) => x.uid == info.sourceId)
          .firstOrNull;
      if (context.mounted && loan != null) showLoanSheet(context, ref, loan);
    case LinkedKind.investment:
      final inv = (await ref.read(investmentListProvider.future))
          .where((x) => x.uid == info.sourceId)
          .firstOrNull;
      if (context.mounted && inv != null) showHoldingSheet(context, ref, inv);
    case LinkedKind.lent || LinkedKind.borrowed:
      final ledger = (await ref.read(ledgerListProvider.future))
          .where((x) => x.uid == info.sourceId)
          .firstOrNull;
      if (context.mounted && ledger != null) {
        await showModalBottomSheet<void>(
          sheetAnimationStyle: kuberSheetStyle(context),
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          backgroundColor: Colors.transparent,
          builder: (_) => LedgerDetailSheet(ledger: ledger),
        );
      }
  }
}

/// Swipe-to-delete (or Delete) on a linked row: "Linked to Home loan. Change
/// it there." with Show. Nothing is deleted.
void showLinkedSwipeSnack(
    BuildContext context, WidgetRef ref, LinkedSourceInfo info) {
  showKuberSnackBar(
    context,
    context.l10n.linkedSwipe(linkedSourceName(context, info)),
    actionLabel: context.l10n.linkedShowAction,
    onAction: () {
      if (context.mounted) openLinkedSource(context, ref, info);
    },
  );
}
