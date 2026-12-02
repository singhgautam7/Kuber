import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'widgets/bs_squircle_shape.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/info_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_empty_state.dart';
import '../../../shared/widgets/kuber_extended_fab.dart';
import '../../settings/providers/settings_provider.dart';
import 'data/bill.dart';
import 'providers/bill_net_provider.dart';
import 'providers/bills_provider.dart';
import 'view_bill_sheet.dart';
import 'widgets/bs_avatar.dart';
import '../../../shared/widgets/kuber_shape_loader.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import '../../../core/motion/pressable.dart';

class BillSplitterScreen extends ConsumerWidget {
  const BillSplitterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final billsAsync = ref.watch(billsListProvider);

    return Scaffold(
      floatingActionButton: KuberExtendedFab(
        icon: Icons.add_rounded,
        label: 'New Split',
        onPressed: () => context.push('/more/tools/split-calculator/add'),
      ),
      floatingActionButtonLocation: kuberFabLocation,
      backgroundColor: cs.surface,
      body: KuberHeaderPage(header: KuberAppBar(
              title: 'Split Calculator',
              showBack: true,
              infoConfig: InfoConstants.splitCalculator,
            ), body: CustomScrollView(
        slivers: [
          KuberHeaderPage.sliverGap(),

          // ── Page Header with action button ─────────────────────────────
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // ── SAVED SPLITS section ───────────────────────────────────────
          SliverToBoxAdapter(
            child: billsAsync.when(
              loading: () => const Center(child: KuberShapeLoader(size: 40)),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (bills) {
                final activeBills = bills
                    .where((bill) => !bill.isArchived)
                    .toList();
                final archivedBills = bills
                    .where((bill) => bill.isArchived)
                    .toList();

                if (activeBills.isEmpty && archivedBills.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: KuberSpace.xxl,
                    ),
                    child: KuberEmptyState(
                      icon: Icons.receipt_long_outlined,
                      title: 'No splits yet',
                      description: 'Tap + to calculate your first split',
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (activeBills.isNotEmpty)
                      _RecentBillsSection(
                        bills: activeBills,
                        title: 'RECENT SPLITS',
                        countLabel: '${activeBills.length} ACTIVE',
                      ),
                    if (archivedBills.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _RecentBillsSection(
                        bills: archivedBills,
                        title: 'ARCHIVED SPLITS',
                        countLabel: '${archivedBills.length} ARCHIVED',
                        isArchived: true,
                      ),
                    ],
                  ],
                );
              },
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      )),
    );
  }
}

// ── RECENT SPLITS SECTION ─────────────────────────────────────────────────────

class _RecentBillsSection extends ConsumerWidget {
  final List<Bill> bills;
  final String title;
  final String countLabel;
  final bool isArchived;

  const _RecentBillsSection({
    required this.bills,
    required this.title,
    required this.countLabel,
    this.isArchived = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final formatter = ref.watch(formatterProvider);
    final currency = ref.watch(currencyProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section header
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: localeFont(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: cs.onSurfaceVariant,
                ),
              ),
              Text(
                countLabel,
                style: localeFont(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),

        // Bill cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: KuberSpace.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: bills
                .map(
                  (bill) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _BillRow(
                      bill: bill,
                      isArchived: isArchived,
                      formattedAmount: formatter.formatCurrency(
                        bill.totalAmount,
                        symbol: currency.symbol,
                      ),
                      onTap: () => _showViewSheet(context, bill),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }

  void _showViewSheet(BuildContext context, Bill bill) {
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ViewBillSheet(bill: bill),
    );
  }
}

class _BillRow extends StatelessWidget {
  final Bill bill;
  final String formattedAmount;
  final VoidCallback onTap;
  final bool isArchived;

  const _BillRow({
    required this.bill,
    required this.formattedAmount,
    required this.onTap,
    this.isArchived = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final status = billStatusForYou(bill);
    final yourShare = yourShareInBill(bill);
    final youInBill = bill.participants.any((p) => p.personName == kYouName);

    final Color statusColor;
    final String statusLabel;
    switch (status) {
      case BillStatus.youLent:
        statusColor = isArchived
            ? cs.onSurfaceVariant
            : context.kuberMoney.income;
        statusLabel = 'OWES YOU';
      case BillStatus.youOwe:
        statusColor = isArchived
            ? cs.onSurfaceVariant
            : context.kuberMoney.expense;
        statusLabel = 'YOU OWE';
      case BillStatus.settled:
        statusColor = cs.onSurfaceVariant;
        statusLabel = 'SETTLED';
      case BillStatus.notInvolved:
        statusColor = cs.onSurfaceVariant;
        statusLabel = '';
    }

    final formatter = AppFormatter.current;

    return Pressable(
      kind: PressKind.card,
      child: Container(
        decoration: ShapeDecoration(
          color: cs.surfaceContainer,
          shape: bsSquircle(14, side: BorderSide(color: cs.outlineVariant)),
        ),
        child: KuberInkWell(
          material: true,
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top row: icon tile + name + amount
                Row(
                  children: [
                    // 42×42 squircle icon tile
                    Container(
                      width: 42,
                      height: 42,
                      decoration: ShapeDecoration(
                        color: cs.surfaceContainerHigh,
                        shape: bsSquircle(
                          12,
                          side: BorderSide(color: cs.outlineVariant),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.receipt_long_rounded,
                        color: isArchived ? cs.onSurfaceVariant : cs.primary,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
    
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bill.name,
                            style: localeFont(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.1,
                              color: cs.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Paid by ${bill.paidByPersonName} · ${bill.participants.length} people · ${DateFormat('d MMM').format(bill.createdAt)}',
                            style: localeFont(
                              fontSize: 11,
                              color: cs.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
    
                    const SizedBox(width: 8),
                    Text(
                      formattedAmount,
                      style: localeFont(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                        color: cs.onSurface,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
    
                // Bottom strip: avatar stack + split badge + your share
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Container(
                    padding: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: cs.outlineVariant, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        // Avatar stack
                        _AvatarStack(
                          names: bill.participants
                              .map((p) => p.personName)
                              .toList(),
                          isMuted: isArchived,
                        ),
                        const SizedBox(width: 4),
    
                        // Split type badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: cs.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(
                              KuberShape.medium,
                            ),
                            border: Border.all(color: cs.outlineVariant),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _splitIcon(bill.splitType),
                                size: 10,
                                color: cs.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _splitLabel(bill.splitType),
                                style: localeFont(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.6,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
    
                        const Spacer(),
    
                        // Your share
                        if (youInBill) ...[
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                statusLabel,
                                style: localeFont(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.8,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                _signedShare(status, formatter, yourShare),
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
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _splitIcon(String splitType) {
    return switch (splitType) {
      'equal' => Icons.drag_handle_rounded,
      'unequal' => Icons.edit_rounded,
      'percentage' => Icons.percent_rounded,
      'fraction' => Icons.call_split_rounded,
      _ => Icons.drag_handle_rounded,
    };
  }

  String _splitLabel(String splitType) {
    return switch (splitType) {
      'equal' => 'EQUAL',
      'unequal' => 'CUSTOM',
      'percentage' => 'PERCENT',
      'fraction' => 'FRACTION',
      _ => splitType.toUpperCase(),
    };
  }

  String _signedShare(
    BillStatus status,
    AppFormatter formatter,
    double amount,
  ) {
    return switch (status) {
      BillStatus.youLent => '+${formatter.formatCurrency(amount.round())}',
      BillStatus.youOwe => '-${formatter.formatCurrency(amount.round())}',
      BillStatus.settled => '—',
      BillStatus.notInvolved => '',
    };
  }
}

class _AvatarStack extends StatelessWidget {
  final List<String> names;
  final bool isMuted;

  const _AvatarStack({required this.names, this.isMuted = false});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final shown = names.take(4).toList();
    final overflow = names.length - shown.length;
    final totalCount = shown.length + (overflow > 0 ? 1 : 0);
    // Each avatar is 24px wide, offset 16px from previous; last one has full 24px width.
    final stackWidth = totalCount == 0 ? 0.0 : (totalCount - 1) * 16.0 + 24.0;

    return SizedBox(
      width: stackWidth,
      height: 24,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ...shown.asMap().entries.map((entry) {
            return Positioned(
              left: entry.key * 16.0,
              child: _mutedAvatar(BsAvatar(name: entry.value, size: 24)),
            );
          }),
          if (overflow > 0)
            Positioned(
              left: shown.length * 16.0,
              child: Container(
                width: 24,
                height: 24,
                decoration: ShapeDecoration(
                  color: cs.surfaceContainerHigh,
                  shape: bsSquircle(
                    8,
                    side: BorderSide(color: cs.outlineVariant),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  '+$overflow',
                  style: localeFont(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _mutedAvatar(Widget child) {
    if (!isMuted) return child;

    return ColorFiltered(
      colorFilter: const ColorFilter.matrix([
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0.2126,
        0.7152,
        0.0722,
        0,
        0,
        0,
        0,
        0,
        1,
        0,
      ]),
      child: Opacity(opacity: 0.45, child: child),
    );
  }
}
