import 'package:flutter/material.dart';

import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/kuber_button_group.dart';

/// Expense / Income / Transfer: a [KuberButtonGroup] (v7.0.0 button-group
/// motion). v7.1.0: each pill carries its type icon (the + menu's arrows,
/// filled when selected, outlined otherwise) instead of the tick; when the
/// labels do not fit (larger text) the unselected pills turn icon-only. At
/// the largest font the pills are 56 dp with 24 dp icons.
class TransactionTypeSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelected;
  final bool enabled;

  const TransactionTypeSelector({
    super.key,
    required this.selected,
    required this.onSelected,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final large = MediaQuery.textScalerOf(context).scale(14) >= 14 * 1.6;
    return KuberButtonGroup<String>(
      height: large ? 56 : 48,
      iconSize: large ? 24 : 18,
      showCheck: false,
      collapseToIcons: true,
      enabled: enabled,
      selected: selected,
      onChanged: onSelected,
      options: [
        KuberButtonOption(
          value: 'expense',
          label: l.expenseLabel,
          icon: Icons.north_east_outlined,
          selectedIcon: Icons.north_east,
        ),
        KuberButtonOption(
          value: 'income',
          label: l.incomeLabel,
          icon: Icons.south_west_outlined,
          selectedIcon: Icons.south_west,
        ),
        KuberButtonOption(
          value: 'transfer',
          label: l.transferLabel,
          icon: Icons.swap_horiz_outlined,
          selectedIcon: Icons.swap_horiz,
        ),
      ],
    );
  }
}
