import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import '../../core/utils/color_harmonizer.dart';
import 'app_button.dart';
import 'kuber_chips.dart';
import 'kuber_list.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';

import '../../core/motion/motion.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/attachment_service.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/utils/icon_mapper.dart';
import '../../features/accounts/providers/account_provider.dart';
import '../../features/categories/providers/category_provider.dart';
import '../../features/transactions/data/transaction.dart';
import '../../features/transactions/helpers/transaction_display.dart';
import '../../features/transactions/providers/transaction_provider.dart';
import '../../features/transactions/data/transaction_repository.dart'
    show LinkedTransactionLockedException;
import '../../features/transactions/widgets/linked/linked_source.dart';
import '../../features/recurring/providers/recurring_provider.dart';
import '../../features/recurring/widgets/rule_sheet.dart';
import '../../features/loans/providers/loan_provider.dart';
import '../../features/loans/widgets/loan_sheet.dart';
import '../../features/investments/providers/investment_provider.dart';
import '../../features/investments/widgets/holding_sheet.dart';
import 'money_widgets.dart';
import 'money_info_sheets.dart';
import 'kuber_form_widgets.dart' show KuberInfoGlyph;
import '../../features/settings/providers/settings_provider.dart';
import '../../features/notes/providers/notes_provider.dart';
import 'category_icon.dart';
import 'timed_snackbar.dart'; // showKuberSnackBar
import '../../features/tags/providers/tag_providers.dart';
import 'info_table.dart';
import 'kuber_bottom_sheet.dart';
import 'sheet_button_section.dart';
import 'kuber_ink_well.dart';

/// Shows the transaction detail bottom sheet with edit/delete actions.
void showTransactionDetailSheet(
  BuildContext context,
  WidgetRef ref,
  Transaction t,
) {
  showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => TransactionDetailSheet(
      transaction: t,
      onEdit: () {
        Navigator.of(context, rootNavigator: true).pop();
        context.push('/add-transaction', extra: t);
      },
      onDelete: () {
        Navigator.of(context, rootNavigator: true).pop();
        deleteTransactionWithUndo(context, ref, t);
      },
    ),
  );
}

/// Deletes the transaction and shows an undo snackbar.
void deleteTransactionWithUndo(BuildContext context, WidgetRef ref, Transaction t) {
  // v7.1.0 Part D: a loan, ledger or investment owns this row; it is deleted
  // there (the repository refuses it too).
  final lookup = ref.read(linkedLookupProvider);
  if (lookup.isLocked(t)) {
    final info = lookup.infoFor(t).valueOrNull;
    if (info != null) showLinkedSwipeSnack(context, ref, info);
    return;
  }
  // If transfer, find pair BEFORE deleting
  Transaction? pair;
  if (t.isTransfer && t.transferId != null) {
    final allTxns = ref.read(transactionListProvider).valueOrNull ?? [];
    pair = allTxns.firstWhereOrNull(
        (tx) => tx.transferId == t.transferId && tx.id != t.id);
  }

  // A race (the link appeared after the check) still ends in the Show snack.
  ref.read(transactionListProvider.notifier).delete(t.id).catchError((Object e) {
    if (e is! LinkedTransactionLockedException) throw e;
    final info = lookup.infoFor(t).valueOrNull;
    if (info != null && context.mounted) showLinkedSwipeSnack(context, ref, info);
  });
  showKuberSnackBar(
    context,
    t.isTransfer ? context.l10n.transferDeleted : context.l10n.transactionDeleted,
    actionLabel: context.l10n.undoLabel,
    onAction: () {
      ref.read(transactionListProvider.notifier).restore(t);
      if (pair != null) {
        ref.read(transactionListProvider.notifier).restore(pair);
      }
    },
  );
}

class TransactionDetailSheet extends ConsumerStatefulWidget {
  final Transaction transaction;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TransactionDetailSheet({
    super.key,
    required this.transaction,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  ConsumerState<TransactionDetailSheet> createState() =>
      _TransactionDetailSheetState();
}

class _TransactionDetailSheetState
    extends ConsumerState<TransactionDetailSheet> {
  /// The latest copy of a linked transaction (see [transactionWatchProvider]);
  /// null until the source changes it.
  Transaction? _live;
  Transaction get transaction => _live ?? widget.transaction;

  /// "Updated from {source}" shows after the source changed a locked value.
  bool _updated = false;

  /// Changed values hold a tint for 2 s.
  bool _tint = false;
  int _version = 0;
  Timer? _tintTimer;

  @override
  void dispose() {
    _tintTimer?.cancel();
    super.dispose();
  }

  /// The locked values as last shown. A snapshot, not the Transaction: the
  /// ledger edit changes the cached object this sheet was opened with in
  /// place, so comparing objects would never see the change.
  static (double, DateTime, String, String) _lockedOf(Transaction t) =>
      (t.amount, t.createdAt, t.accountId, t.type);
  late (double, DateTime, String, String) _shown;

  @override
  void initState() {
    super.initState();
    _shown = _lockedOf(widget.transaction);
  }

  void _onWatched(AsyncValue<Transaction?> next, LinkedSourceInfo? info) {
    if (next is! AsyncData<Transaction?> || !mounted) return;
    final fresh = next.value;
    if (fresh == null) {
      _onRemoved(info);
      return;
    }
    final changed = _lockedOf(fresh) != _shown;
    setState(() {
      _live = fresh;
      if (changed) {
        _shown = _lockedOf(fresh);
        _updated = true;
        _tint = true;
        _version++;
      }
    });
    if (changed) {
      _tintTimer?.cancel();
      _tintTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _tint = false);
      });
    }
  }

  /// The source deleted this transaction: close the sheet, say so.
  void _onRemoved(LinkedSourceInfo? info) {
    final l = context.l10n;
    final message = switch (info?.kind) {
      LinkedKind.loan => l.linkedRemovedLoan(info!.name),
      LinkedKind.investment => l.linkedRemovedInvestment(info!.name),
      _ => l.linkedRemovedLedger,
    };
    final overlay = Overlay.of(context, rootOverlay: true);
    final snackContext = Navigator.of(context, rootNavigator: true).context;
    final route = ModalRoute.of(context);
    final nav = Navigator.of(context, rootNavigator: true);
    // A source sheet may be open on top: only remove this sheet.
    if (route != null && route.isCurrent) {
      nav.pop();
    } else if (route != null) {
      nav.removeRoute(route);
    }
    showKuberSnackBar(snackContext, message, overlay: overlay);
  }

  void _why(LinkedSourceInfo? info, String? field, {bool delete = false}) {
    if (info == null) return;
    showLinkedWhySheet(context, ref, info, field: field, delete: delete);
  }

  String _formatDetailDatetime(DateTime dt) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(dt.year, dt.month, dt.day);
    final timeStr = DateFormatter.time(dt);
    if (d == today) return 'Today • $timeStr';
    if (d == today.subtract(const Duration(days: 1))) return 'Yesterday • $timeStr';
    if (dt.year != now.year) return '${DateFormat('d MMM yyyy').format(dt)} • $timeStr';
    return '${DateFormat('EEE, d MMM').format(dt)} • $timeStr';
  }

  /// Derives the human Source label + icon from the transaction's provenance.
  ///
  /// The source is one of six values, decided from stored fields:
  ///  * `importSource == 'sms'` → SMS
  ///  * `linkedRuleType == 'recurring'` → Recurring
  ///  * `linkedRuleType == 'loan'` → Loan
  ///  * `linkedRuleType == 'investment'` → Investment / SIP
  ///  * `linkedRuleType == 'lent' | 'borrowed'` → Lent or Borrowed
  ///  * everything else → Entered by you
  ///
  /// Older auto-created rows may carry a `linkedRuleId` but a null
  /// `linkedRuleType` (the type field was added later). For those we resolve
  /// the id against the recurring rules so they still read as "Recurring".
  ({String label, IconData icon}) _source(BuildContext context) {
    final t = transaction;
    if (t.sourceNoteId != null) {
      return (
        label: 'Added from Kuber Notes',
        icon: Icons.sticky_note_2_outlined,
      );
    }
    if (t.importSource == 'sms') {
      return (label: context.l10n.sourceSms, icon: Icons.sms_outlined);
    }
    // Quick Add / Ask Kuber provenance. English literals, matching the
    // Kuber Notes label above (these are English-only features). The original
    // typed / spoken text is stored in `quickAddNote` and renders in the
    // "ADDED USING PROMPT" block below, mirroring how the SMS body is shown.
    if (t.importSource == 'quick_add') {
      return (label: 'Quick Add', icon: Icons.flash_on_rounded);
    }
    if (t.importSource == 'ask_kuber') {
      return (label: 'Ask Kuber', icon: Icons.auto_awesome_rounded);
    }

    // Posted by a loan EMI, SIP or recurring rule: "Auto-recorded from ...".
    final link = _resolveLink();
    // (Manual loan / investment top-ups keep their plain Loan / Investment label.)
    if (link != null && (t.isScheduled || link.type == 'recurring')) {
      final l = context.l10n;
      final label = switch ((link.type, link.deleted)) {
        ('loan', false) => l.txnSourceLoans,
        ('investment', false) => l.txnSourceInvestments,
        ('recurring', false) => l.txnSourceRecurring,
        ('loan', true) => l.txnSourceDeletedLoan,
        ('investment', true) => l.txnSourceDeletedInvestment,
        _ => l.txnSourceDeletedRecurring,
      };
      return (label: label, icon: Icons.event_repeat_rounded);
    }
    final type = t.linkedRuleType;
    switch (type) {
      case 'recurring':
        return (label: context.l10n.sourceRecurring, icon: Icons.repeat_rounded);
      case 'loan':
        return (label: context.l10n.sourceLoan, icon: Icons.account_balance_rounded);
      case 'investment':
        return (label: context.l10n.sourceInvestment, icon: Icons.trending_up_rounded);
      case 'lent':
      case 'borrowed':
        return (label: context.l10n.sourceLentBorrowed, icon: Icons.swap_horiz_rounded);
    }
    return (label: context.l10n.sourceManual, icon: Icons.edit_outlined);
  }

  /// The loan / investment / recurring rule that posted this transaction, or
  /// null for any other provenance. `deleted`: the source no longer exists
  /// (no button, the Source row says so). Called from build (watches).
  ({String type, bool deleted, String name, VoidCallback? onTap})? _resolveLink() {
    final t = transaction;
    var type = t.sourceType ?? t.linkedRuleType;
    final id = t.sourceId ?? t.linkedRuleId;
    final rules = ref.watch(recurringListProvider).valueOrNull ?? const [];
    // Older rows carry a rule id but no type: resolve against the rules.
    if (type == null && id != null && rules.any((r) => '${r.id}' == id)) {
      type = 'recurring';
    }
    if (id == null) return null;
    switch (type) {
      case 'recurring':
        final rule = rules.where((r) => '${r.id}' == id).firstOrNull;
        return (
          type: 'recurring',
          deleted: rule == null,
          name: rule?.name ?? '',
          onTap: rule == null ? null : () => showRuleSheet(context, ref, rule),
        );
      case 'loan':
        final loan = (ref.watch(loanListProvider).valueOrNull ?? const [])
            .where((x) => x.uid == id)
            .firstOrNull;
        return (
          type: 'loan',
          deleted: loan == null,
          name: loan?.name ?? '',
          onTap: loan == null ? null : () => showLoanSheet(context, ref, loan),
        );
      case 'investment':
        final inv = (ref.watch(investmentListProvider).valueOrNull ?? const [])
            .where((x) => x.uid == id)
            .firstOrNull;
        return (
          type: 'investment',
          deleted: inv == null,
          name: inv?.name ?? '',
          onTap: inv == null ? null : () => showHoldingSheet(context, ref, inv),
        );
    }
    return null;
  }

  /// Opens the source note in the editor, or falls back to a snackbar when
  /// the note has been deleted.
  Future<void> _openSourceNote() async {
    final id = int.tryParse(transaction.sourceNoteId ?? '');
    final note = id == null
        ? null
        : await ref.read(notesRepositoryProvider).getById(id);
    if (!mounted) return;
    if (note == null) {
      showKuberSnackBar(context, 'This note was deleted.');
      return;
    }
    Navigator.of(context, rootNavigator: true).pop();
    context.push('/notes/editor?id=${note.id}');
  }

  /// Values swapped by the source cross-fade on fx.default (Off: instant).
  Widget _crossFade(Widget body) => AnimatedSwitcher(
        duration: KuberMotion.levelOf(context) == MotionLevel.off
            ? Duration.zero
            : KuberMotion.fxDefault,
        child: SizedBox(
          key: ValueKey(_version),
          width: double.infinity,
          child: body,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isTransfer = transaction.isTransfer;

    // v7.1.0 Part D: a transaction owned by a loan, ledger entry or
    // investment (field check first, then the cached lookup). A list still
    // loading counts as locked; a source that is gone makes it a normal one.
    final linkedAsync = linkedKindOf(transaction) == null
        ? null
        : ref.watch(linkedSourceInfoProvider(transaction));
    final info = linkedAsync?.valueOrNull;
    final locked = linkedAsync != null && (linkedAsync.isLoading || info != null);
    final goneSource = linkedAsync != null && linkedAsync.hasValue && info == null;
    if (linkedAsync != null) {
      ref.listen(transactionWatchProvider(transaction.id),
          (_, next) => _onWatched(next, info));
    }

    final category = ref.watch(categoryListProvider.select(
      (async) => async.whenOrNull(
        data: (cats) => cats.firstWhereOrNull(
          (c) => c.id.toString() == transaction.categoryId,
        ),
      ),
    ));

    final account = ref.watch(allAccountsProvider.select(
      (async) => async.whenOrNull(
        data: (accs) => accs.firstWhereOrNull(
          (a) => a.id.toString() == transaction.accountId,
        ),
      ),
    ));

    // Transfer-specific lookups
    String? fromAccountName;
    String? toAccountName;
    if (isTransfer) {
      fromAccountName = account?.name;
      final pairAccountId = ref.watch(transactionListProvider.select(
        (async) => async.whenOrNull(
          data: (txns) => txns
              .firstWhereOrNull(
                  (t) => t.transferId == transaction.transferId && t.id != transaction.id)
              ?.accountId,
        ),
      ));
      toAccountName = pairAccountId != null
          ? ref.watch(allAccountsProvider.select(
              (async) => async.whenOrNull(
                data: (accs) => accs.firstWhereOrNull(
                  (a) => a.id.toString() == pairAccountId,
                )?.name,
              ),
            ))
          : null;
    }

    final isIncome = transaction.type == 'income';
    final amountColor = isTransfer
        ? cs.onSurface
        : (isIncome ? context.kuberMoney.income : context.kuberMoney.expense);

    final formattedAmount = ref.watch(formatterProvider).formatCurrency(transaction.amount);
    final amountText = isTransfer
        ? formattedAmount
        : (isIncome ? '+$formattedAmount' : '−$formattedAmount');
    final iconData = isTransfer
        ? Icons.swap_horiz_rounded
        : (category != null
            ? IconMapper.fromString(category.icon)
            : Icons.category);
    final iconColor = isTransfer
        ? cs.onSurfaceVariant
        : (category != null ? Color(category.colorValue) : cs.primary);
    final displayName = txnDisplayName(
      transaction,
      categoryName: category?.name,
      fromAccountName: fromAccountName,
      toAccountName: toAccountName,
      expenseLabel: context.l10n.txnFallbackExpense,
      incomeLabel: context.l10n.txnFallbackIncome,
    );

    // Account display
    String accountDisplay = account?.name ?? context.l10n.unknownLabel;
    if (account?.last4Digits != null && account!.last4Digits!.isNotEmpty) {
      accountDisplay += ' •••• ${account.last4Digits}';
    }
    final accountIcon = account?.icon != null
        ? IconMapper.fromString(account!.icon!)
        : Icons.account_balance_wallet_rounded;
    final accountColor = account?.colorValue != null
        ? Color(account!.colorValue!)
        : cs.primary;

    final dateLabel = _formatDetailDatetime(transaction.createdAt);
    var source = _source(context);
    if (goneSource) {
      source = (
        label: switch (linkedKindOf(transaction)!) {
          LinkedKind.loan => context.l10n.linkedWasLoan,
          LinkedKind.investment => context.l10n.linkedWasInvestment,
          _ => context.l10n.linkedWasLedger,
        },
        icon: Icons.link_off_rounded,
      );
    }
    final link = _resolveLink();
    final hasSms = transaction.importSource == 'sms' &&
        transaction.importedFromSms != null &&
        transaction.importedFromSms!.isNotEmpty;

    final tags = ref.watch(transactionTagsProvider(transaction.id)).valueOrNull ?? [];

    // ── InfoTable rows ──────────────────────────────────────────────────────
    final rows = <InfoTableRow>[
      InfoTableDataRow(
        label: context.l10n.dateTimeTitle,
        value: dateLabel,
        valueTrailingIcon: locked ? Icons.lock_outline_rounded : null,
        onTap: locked ? () => _why(info, context.l10n.dateTimeTitle) : null,
        onLongPress: locked ? () => _why(info, context.l10n.dateTimeTitle) : null,
      ),
      InfoTableDataRow(
        label: context.l10n.accountLabel,
        value: accountDisplay,
        valueLeadingIcon: accountIcon,
        valueIconColor: harmonizeCategory(context, accountColor),
        valueTrailingIcon: locked ? Icons.lock_outline_rounded : null,
        onTap: locked ? () => _why(info, context.l10n.accountLabel) : null,
        onLongPress: locked ? () => _why(info, context.l10n.accountLabel) : null,
      ),
      InfoTableDataRow(
        label: context.l10n.categoryLabel,
        value: isTransfer
            ? context.l10n.transferLabel
            : (category?.name ??
                (isIncome ? context.l10n.incomeLabel : context.l10n.noneLabel)),
        valueLeadingIcon: iconData,
        valueIconColor: isTransfer
            ? cs.onSurfaceVariant
            : harmonizeCategory(context, iconColor),
      ),
      if (locked)
        InfoTableDataRow(
          label: context.l10n.typeLabel,
          value: isTransfer
              ? context.l10n.transferLabel
              : (isIncome ? context.l10n.incomeLabel : context.l10n.expenseLabel),
          valueTrailingIcon: Icons.lock_outline_rounded,
          onTap: () => _why(info, context.l10n.typeLabel),
          onLongPress: () => _why(info, context.l10n.typeLabel),
        ),
      if (transaction.sourceNoteId != null)
        InfoTableDataRow(
          label: context.l10n.sourceLabel,
          value: source.label,
          valueLeadingIcon: source.icon,
          valueIconColor: cs.primary,
          valueColor: cs.primary,
          tappable: true,
          onTap: _openSourceNote,
        )
      else
        InfoTableDataRow(
          label: context.l10n.sourceLabel,
          value: source.label,
          valueLeadingIcon: source.icon,
          valueIconColor: cs.onSurfaceVariant,
        ),
    ];

    return KuberBottomSheet(
      title: displayName,
      subtitle: (isTransfer
              ? context.l10n.transferLabel
              : (transaction.type == 'income'
                    ? context.l10n.incomeLabel
                    : context.l10n.expenseLabel))
          .toUpperCase(),
      leadingIcon: isTransfer
          ? Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: cs.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(iconData, size: 24, color: cs.onSurfaceVariant),
            )
          : CategoryIcon.square(
              icon: iconData,
              rawColor: iconColor,
              size: 48,
            ),
      actions: SheetButtonSection(
        padding: EdgeInsets.zero,
        actions: [
          SheetAction(
            label: context.l10n.editLabel,
            icon: Icons.edit_outlined,
            onPressed: widget.onEdit,
          ),
          SheetAction(
            label: context.l10n.deleteLabel,
            icon: Icons.delete_outline_rounded,
            destructive: true,
            onPressed: locked ? () => _why(info, null, delete: true) : widget.onDelete,
          ),
        ],
      ),
      child: _crossFade(Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (locked && info != null) ...[
            LinkedSourceBanner(info: info, updated: _updated),
            const SizedBox(height: KuberSpace.xl - 4),
          ],
          if (locked)
            _LockedAmount(
              caption: context.l10n.transactionAmount,
              amount: amountText,
              color: amountColor,
              tint: _tint,
              onTap: () => _why(info, context.l10n.transactionAmount),
            )
          else
            SheetAmountHero(
              caption: context.l10n.transactionAmount,
              amount: amountText,
              amountColor: amountColor,
            ),
          const SizedBox(height: KuberSpace.xl - 4),
          InfoTable(rows: rows),
          // Loan / ledger / investment are the banner's job now; recurring
          // keeps this link.
          if (link != null && !link.deleted && link.type == 'recurring')
            Align(
              alignment: Alignment.centerRight,
              child: SourceLinkButton(
                  label: context.l10n.txnSourceLink(link.name), onTap: link.onTap),
            ),
          if (transaction.principalPart != null && transaction.interestPart != null) ...[
            const SizedBox(height: KuberSpace.xl - 4),
            Row(children: [
              Flexible(
                child: Text(context.l10n.msTxnSplit.toUpperCase(),
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        color: cs.onSurfaceVariant, letterSpacing: 0.8)),
              ),
              // Changed by the user to match the bank (A2).
              if (transaction.splitEdited) ...[
                const SizedBox(width: 8),
                KuberPill(label: context.l10n.msTxnEdited, tone: KuberTone.neutral),
                KuberInfoGlyph(
                    onTap: () => showMoneyInfo(context, ref, MoneyInfo.splitEdited)),
              ],
            ]),
            SizedBox(height: transaction.splitEdited ? 0 : 8),
            KuberCard(
              padding: const EdgeInsets.all(16),
              child: EmiSplitBar(
                principal: transaction.principalPart!,
                interest: transaction.interestPart!,
                principalText: ref.watch(formatterProvider).formatCurrency(transaction.principalPart!),
                interestText: ref.watch(formatterProvider).formatCurrency(transaction.interestPart!),
              ),
            ),
          ],

          // ── "View note" (Kuber Notes provenance, per 1m) ─────────────────
          if (transaction.sourceNoteId != null) ...[
            const SizedBox(height: KuberSpace.xl - 4),
            _ViewSourceNoteButton(
              sourceNoteId: transaction.sourceNoteId!,
              onTap: _openSourceNote,
            ),
          ],

          // ── Notes ────────────────────────────────────────────────────────
          if (transaction.notes != null && transaction.notes!.isNotEmpty)
            _LabeledBlock(
              label: context.l10n.notesUpper,
              child: Text(
                transaction.notes!,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge!
                    .copyWith(color: cs.onSurface),
              ),
            ),

          if (transaction.quickAddNote != null &&
              transaction.quickAddNote!.isNotEmpty)
            _LabeledBlock(
              label: context.l10n.addedUsingPrompt,
              child: Text(
                transaction.quickAddNote!,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge!
                    .copyWith(color: cs.onSurface),
              ),
            ),

          // ── Tags ─────────────────────────────────────────────────────────
          if (tags.isNotEmpty)
            _LabeledBlock(
              label: context.l10n.attachedTags,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final tag in tags)
                    KuberChip(label: '#${tag.name}', icon: Icons.sell_outlined),
                ],
              ),
            ),

          // ── Original SMS ───────────────────────────────────────────────
          if (hasSms)
            _LabeledBlock(
              label: context.l10n.originalSmsLabel,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: KuberSpace.lg, vertical: KuberSpace.md),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: KuberShape.mediumR,
                ),
                child: Text(
                  transaction.importedFromSms!,
                  style: monoFont(
                    fontSize: 12,
                    height: 19 / 12,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ),

          // ── Attachments ────────────────────────────────────────────────
          if (transaction.attachmentPaths.isNotEmpty)
            _LabeledBlock(
              label: context.l10n.attachmentsLabel,
              child: SizedBox(
                height: 64,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: transaction.attachmentPaths.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: KuberSpace.sm),
                  itemBuilder: (context, index) {
                    final path = transaction.attachmentPaths[index];
                    final isImage =
                        AttachmentService.getFileType(path) == 'image';
                    return Pressable(
                      kind: PressKind.card,
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: cs.surfaceContainerHigh,
                          borderRadius: KuberShape.mediumR,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                        isImage
                            ? Image.file(
                                File(path),
                                fit: BoxFit.cover,
                                width: 64,
                                height: 64,
                                errorBuilder: (_, __, ___) => Icon(
                                  Icons.broken_image_outlined,
                                  color: cs.onSurfaceVariant,
                                ),
                              )
                            : Center(
                                child: Icon(
                                  Icons.picture_as_pdf,
                                  color: cs.error,
                                  size: 28,
                                ),
                              ),
                            KuberInkWell(
                              material: true,
                              borderRadius: KuberShape.mediumR,
                              onTap: () => OpenFilex.open(path),
                              child: const SizedBox.expand(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      )),
    );
  }
}

/// The amount of a linked transaction: same type as [SheetAmountHero], a 16 dp
/// lock after the value, and a primary tint for 2 s after the source changed it.
class _LockedAmount extends StatelessWidget {
  final String caption;
  final String amount;
  final Color color;
  final bool tint;
  final VoidCallback onTap;
  const _LockedAmount({
    required this.caption,
    required this.amount,
    required this.color,
    required this.tint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final fade = KuberMotion.levelOf(context) == MotionLevel.off
        ? Duration.zero
        : KuberMotion.fxDefault;
    return Semantics(
      button: true,
      label: '$caption, $amount, ${context.l10n.linkedLocked}',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: fade,
        decoration: BoxDecoration(
          color: tint ? cs.primary.withValues(alpha: .12) : Colors.transparent,
          borderRadius: KuberShape.mediumR,
        ),
        child: KuberInkWell(
          onTap: onTap,
          borderRadius: KuberShape.mediumR,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                caption.toUpperCase(),
                style: theme.textTheme.labelMedium!
                    .copyWith(letterSpacing: 0.8, color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: KuberSpace.xs),
              Row(
                children: [
                  Flexible(
                    child: Text(amount,
                        style: theme.textTheme.headlineMedium!
                            .copyWith(color: color)),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.lock_outline_rounded,
                      size: 16, color: cs.onSurfaceVariant),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bordered full-width "View note: "title"" button below the info table for
/// transactions created from Kuber Notes (per 1m).
class _ViewSourceNoteButton extends ConsumerWidget {
  final String sourceNoteId;
  final VoidCallback onTap;

  const _ViewSourceNoteButton({
    required this.sourceNoteId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = int.tryParse(sourceNoteId);
    return FutureBuilder(
      future: id == null
          ? Future.value(null)
          : ref.read(notesRepositoryProvider).getById(id),
      builder: (context, snapshot) {
        final note = snapshot.data;
        final label = note == null
            ? 'View note'
            : 'View note: "${note.title.isEmpty ? 'Untitled note' : note.title}"';
        return AppButton(
          label: label,
          icon: Icons.sticky_note_2_outlined,
          type: AppButtonType.outline,
          height: 40,
          fullWidth: true,
          onPressed: onTap,
        );
      },
    );
  }
}

/// Small uppercase-label block used for Notes / Attachments sections below the
/// info table.
class _LabeledBlock extends StatelessWidget {
  final String label;
  final Widget child;
  const _LabeledBlock({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: KuberSpace.xl - 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KuberSectionHeader(title: label),
          child,
        ],
      ),
    );
  }
}
