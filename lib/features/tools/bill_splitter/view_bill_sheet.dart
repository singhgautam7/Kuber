import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'widgets/bs_squircle_shape.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_button.dart';
import '../../ledger/data/ledger_prefill.dart';
import '../../settings/providers/settings_provider.dart';
import 'data/bill.dart';
import 'providers/bills_provider.dart';
import 'providers/bill_net_provider.dart';
import 'widgets/bs_avatar.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import '../../../core/motion/pressable.dart';

class ViewBillSheet extends ConsumerWidget {
  final Bill bill;
  const ViewBillSheet({super.key, required this.bill});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final formatter = ref.watch(formatterProvider);
    final currency = ref.watch(currencyProvider);
    final splitLabel = _splitLabel(bill.splitType);
    String formatAmount(double amount) =>
        formatter.formatCurrency(amount, symbol: currency.symbol);

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      minChildSize: 0.4,
      expand: false,
      builder: (_, scrollCtrl) => Container(
        decoration: BoxDecoration(
          color: cs.surfaceContainer,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(KuberShape.extraLarge),
          ),
          border: Border(
            top: BorderSide(color: cs.outlineVariant),
            left: BorderSide(color: cs.outlineVariant),
            right: BorderSide(color: cs.outlineVariant),
          ),
        ),
        child: Column(
          children: [
            // Drag handle
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 4),
              child: Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: cs.outline,
                    borderRadius: BorderRadius.circular(KuberShape.full),
                  ),
                ),
              ),
            ),

            // Hero header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${DateFormat('d MMM yyyy').format(bill.createdAt).toUpperCase()} · $splitLabel SPLIT',
                              style: localeFont(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              bill.name,
                              style: localeFont(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -0.6,
                                color: cs.onSurface,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      BsSquircleButton(
                        onPressed: () =>
                            Navigator.of(context, rootNavigator: true).pop(),
                        icon: Icons.close_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Total + paid-by row
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: ShapeDecoration(
                      color: cs.surfaceContainerHigh,
                      shape: bsSquircle(
                        12,
                        side: BorderSide(color: cs.outlineVariant),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'TOTAL',
                                style: localeFont(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                formatter.formatCurrency(
                                  bill.totalAmount,
                                  symbol: currency.symbol,
                                ),
                                style: localeFont(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.7,
                                  color: cs.onSurface,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 48,
                          color: cs.outlineVariant,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PAID BY',
                                style: localeFont(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.1,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  BsAvatar(
                                    name: bill.paidByPersonName,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      bill.paidByPersonName,
                                      style: localeFont(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.1,
                                        color: bill.paidByPersonName == kYouName
                                            ? cs.primary
                                            : cs.onSurface,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Divider(height: 1, color: cs.outlineVariant),

            // Breakdown scroll area
            Expanded(
              child: SingleChildScrollView(
                controller: scrollCtrl,
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BREAKDOWN · ${bill.participants.length} PEOPLE',
                      style: localeFont(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Container(
                      decoration: ShapeDecoration(
                        color: cs.surfaceContainerHigh,
                        shape: bsSquircle(
                          12,
                          side: BorderSide(color: cs.outlineVariant),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: bill.participants.asMap().entries.map((
                          entry,
                        ) {
                          final i = entry.key;
                          final p = entry.value;
                          final isLast = i == bill.participants.length - 1;
                          final isPayer = p.personName == bill.paidByPersonName;

                          String statusLabel;
                          Color statusColor;
                          if (isPayer) {
                            statusLabel = 'PAID THE BILL';
                            statusColor = cs.primary;
                          } else if (bill.paidByPersonName == kYouName) {
                            statusLabel = 'OWES YOU';
                            statusColor = context.kuberMoney.income;
                          } else if (p.personName == kYouName) {
                            statusLabel = 'YOU OWE';
                            statusColor = context.kuberMoney.expense;
                          } else {
                            statusLabel = 'OWES';
                            statusColor = cs.onSurfaceVariant;
                          }

                          return Container(
                            decoration: BoxDecoration(
                              color: isPayer
                                  ? cs.primary.withValues(alpha: 0.08)
                                  : null,
                              border: isLast
                                  ? null
                                  : Border(
                                      bottom: BorderSide(
                                        color: cs.outlineVariant,
                                      ),
                                    ),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                BsAvatar(name: p.personName, size: 36),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p.personName,
                                        style: localeFont(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: cs.onSurface,
                                          letterSpacing: -0.1,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        statusLabel,
                                        style: localeFont(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.7,
                                          color: statusColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (!isPayer)
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        formatter.formatCurrency(
                                          p.share,
                                          symbol: currency.symbol,
                                        ),
                                        style: localeFont(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: -0.2,
                                          color: statusColor,
                                          fontFeatures: const [
                                            FontFeature.tabularFigures(),
                                          ],
                                        ),
                                      ),
                                      if (bill.splitType == 'percentage' &&
                                          p.rawInput != null)
                                        Text(
                                          '${p.rawInput!.toStringAsFixed(0)}% of total',
                                          style: localeFont(
                                            fontSize: 11,
                                            color: cs.onSurfaceVariant,
                                          ),
                                        ),
                                      if (bill.splitType == 'fraction' &&
                                          p.rawInput != null)
                                        Text(
                                          '${p.rawInput!.toStringAsFixed(0)} parts',
                                          style: localeFont(
                                            fontSize: 11,
                                            color: cs.onSurfaceVariant,
                                          ),
                                        ),
                                    ],
                                  )
                                else
                                  Text(
                                    formatter.formatCurrency(
                                      bill.totalAmount,
                                      symbol: currency.symbol,
                                    ),
                                    style: localeFont(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.2,
                                      color: cs.primary,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _LedgerActionsCard(
                      bill: bill,
                      formatAmount: formatAmount,
                      onAdd: (debt) =>
                          _openLedgerForDebt(context, bill, debt, formatAmount),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),

            // Action footer
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: cs.outlineVariant)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: bill.isArchived ? 'Unarchive' : 'Archive',
                      type: AppButtonType.outline,
                      icon: bill.isArchived
                          ? Icons.unarchive_outlined
                          : Icons.archive_outlined,
                      height: 48,
                      onPressed: () => _toggleArchive(context, ref),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Trash button
                  Pressable(
                    kind: PressKind.iconButton,
                    child: Container(
                      decoration: ShapeDecoration(
                        color: cs.errorContainer,
                        shape: bsSquircle(
                          10,
                          side: BorderSide(color: cs.error.withValues(alpha: 0.35)),
                        ),
                      ),
                      child: KuberInkWell(
                        material: true,
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => _confirmDelete(context, ref),
                        child: SizedBox(
                          width: 48,
                          height: 48,
                          child: Icon(Icons.delete_outline_rounded, color: cs.error, size: 20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog<bool>(
      animationStyle: kuberDialogStyle(context),
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Bill?'),
        content: Text('Delete "${bill.name}"? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    ).then((confirmed) {
      if (confirmed == true && context.mounted) {
        ref.read(billsListProvider.notifier).delete(bill.id);
        Navigator.of(context, rootNavigator: true).pop();
      }
    });
  }

  void _toggleArchive(BuildContext context, WidgetRef ref) {
    ref.read(billsListProvider.notifier).setArchived(bill.id, !bill.isArchived);
    Navigator.of(context, rootNavigator: true).pop();
  }

  void _openLedgerForDebt(
    BuildContext context,
    Bill bill,
    SplitDebt debt,
    String Function(double amount) formatAmount,
  ) {
    Navigator.of(context, rootNavigator: true).pop();
    context.push(
      '/ledger/add',
      extra: LedgerPrefill(
        personName: debt.personName,
        type: debt.type,
        amount: debt.amount,
        entryDate: DateTime.now(),
        notes: splitLedgerNote(
          bill: bill,
          debt: debt,
          formatAmount: formatAmount,
        ),
      ),
    );
  }

  String _splitLabel(String type) => switch (type) {
    'equal' => 'EQUAL',
    'unequal' => 'CUSTOM',
    'percentage' => 'PERCENT',
    'fraction' => 'FRACTION',
    _ => type.toUpperCase(),
  };
}

class _LedgerActionsCard extends StatelessWidget {
  final Bill bill;
  final String Function(double amount) formatAmount;
  final ValueChanged<SplitDebt> onAdd;

  const _LedgerActionsCard({
    required this.bill,
    required this.formatAmount,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final debts = debtsForYou(bill);

    return Container(
      decoration: ShapeDecoration(
        color: cs.surfaceContainerHigh,
        shape: bsSquircle(12, side: BorderSide(color: cs.outlineVariant)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'LEND / BORROW',
                    style: localeFont(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 15,
                  color: cs.onSurfaceVariant,
                ),
              ],
            ),
          ),
          Divider(height: 1, color: cs.outlineVariant),
          if (debts.isEmpty)
            Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'No Lend/Borrow entry is needed because You are not part of what is owed.',
                style: localeFont(
                  fontSize: 12,
                  height: 1.35,
                  color: cs.onSurfaceVariant,
                ),
              ),
            )
          else
            ...debts.asMap().entries.map((entry) {
              final debt = entry.value;
              final isLast = entry.key == debts.length - 1;
              final color = debt.isLent
                  ? context.kuberMoney.income
                  : context.kuberMoney.expense;
              final label = debt.isLent
                  ? '${debt.personName} owes You'
                  : 'You owe ${debt.personName}';

              return Container(
                decoration: BoxDecoration(
                  border: isLast
                      ? null
                      : Border(bottom: BorderSide(color: cs.outlineVariant)),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    BsAvatar(name: debt.personName, size: 34),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: localeFont(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            formatAmount(debt.amount),
                            style: localeFont(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: cs.onSurface,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Pressable(
                      kind: PressKind.chip,
                      child: Container(
                        decoration: BoxDecoration(
                          color: cs.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(KuberShape.small),
                          border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
                        ),
                        child: KuberInkWell(
                          material: true,
                          borderRadius: BorderRadius.circular(KuberShape.small),
                          onTap: () => onAdd(debt),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                            child: Text(
                              'ADD',
                              style: localeFont(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                                color: cs.primary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}
