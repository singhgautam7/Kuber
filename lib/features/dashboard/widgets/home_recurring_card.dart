import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/color_harmonizer.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/icon_mapper.dart';
import '../../settings/providers/settings_provider.dart';
import '../../categories/providers/category_provider.dart';
import '../../recurring/providers/recurring_provider.dart';
import '../../recurring/widgets/rule_sheet.dart';
import '../../../core/motion/pressable.dart';
import '../../../shared/widgets/kuber_home_widget_title.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

class HomeRecurringCard extends ConsumerWidget {
  const HomeRecurringCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final upcomingAsync = ref.watch(upcomingRecurringProvider);
    final categoryMapAsync = ref.watch(categoryMapProvider);
    final fmt = ref.watch(formatterProvider);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;

    return upcomingAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
      data: (rules) {
        if (rules.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: KuberSpace.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KuberHomeWidgetTitle(
                title: context.l10n.recurringHeader,
                // tap-exempt: text link
                trailing: GestureDetector(
                  onTap: () => context.push('/more/recurring'),
                  child: Text(
                    context.l10n.viewAll,
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: cs.primary,
                    ),
                  ),
                ),
              ),
              categoryMapAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (catMap) => Column(
                  children: rules.map((rule) {
                    final catId = int.tryParse(rule.categoryId);
                    final cat = catId != null ? catMap[catId] : null;
                    final now = DateTime.now();
                    final today = DateTime(now.year, now.month, now.day);
                    final dueDay = DateTime(
                      rule.nextDueAt.year,
                      rule.nextDueAt.month,
                      rule.nextDueAt.day,
                    );

                    String statusLabel;
                    Color statusColor;
                    if (dueDay.isBefore(today)) {
                      statusLabel = context.l10n.statusProcessed;
                      statusColor = context.kuberMoney.income;
                    } else if (dueDay.isAtSameMomentAs(today)) {
                      statusLabel = context.l10n.statusPending;
                      statusColor = cs.primary;
                    } else {
                      statusLabel = context.l10n.statusScheduled;
                      statusColor = cs.onSurfaceVariant;
                    }

                    final catColor = cat != null
                        ? harmonizeCategory(context, Color(cat.colorValue))
                        : cs.onSurfaceVariant;

                    return Pressable(
                      kind: PressKind.card,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: KuberSpace.sm),
                        decoration: BoxDecoration(
                          color: cs.surfaceContainer,
                          borderRadius: BorderRadius.circular(
                            KuberShape.largeIncreased,
                          ),
                          border: Border.all(
                            color: cs.outlineVariant.withValues(alpha: 0.5),
                          ),
                        ),
                        child: KuberInkWell(
                          material: true,
                          borderRadius: BorderRadius.circular(
                            KuberShape.largeIncreased,
                          ),
                          onTap: () => showRuleSheet(context, ref, rule),
                          child: Padding(
                            padding: const EdgeInsets.all(KuberSpace.md),
                            child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: catColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(
                                  KuberShape.medium,
                                ),
                              ),
                              child: Icon(
                                cat != null
                                    ? IconMapper.fromString(cat.icon)
                                    : Icons.category_outlined,
                                color: catColor,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: KuberSpace.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    rule.name,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: cs.onSurface,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                  Text(
                                    DateFormat('MMM d').format(rule.nextDueAt),
                                    style: textTheme.labelSmall?.copyWith(
                                      color: cs.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: KuberSpace.md),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  maskAmount(
                                    fmt.formatCurrency(rule.amount),
                                    ref.watch(privacyModeProvider),
                                  ),
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: rule.type == 'income'
                                        ? context.kuberMoney.income
                                        : cs.onSurface,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(
                                      KuberShape.small,
                                    ),
                                    border: Border.all(
                                      color: statusColor.withValues(alpha: 0.2),
                                    ),
                                  ),
                                  child: Text(
                                    statusLabel,
                                    style: localeFont(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: statusColor,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
