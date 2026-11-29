import 'package:flutter/material.dart';
import '../../../shared/widgets/category_icon.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/kuber_skeleton.dart';
import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/locale_font.dart';

import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/account_helpers.dart';
import '../../accounts/data/account.dart';

class TransferAccountTile extends StatelessWidget {
  final String label;
  final Account? account;
  final VoidCallback onTap;

  /// Accounts not cached yet: skeleton icon, no title, taps off; the row
  /// fades to its value when the accounts arrive (same as [SelectorTile]).
  final bool loading;

  const TransferAccountTile({
    super.key,
    required this.label,
    required this.account,
    required this.onTap,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final color = account != null
        ? resolveAccountColor(account!)
        : cs.onSurfaceVariant;
    final icon = account != null
        ? resolveAccountIcon(account!)
        : Icons.account_balance_wallet_outlined;

    // From / To row inside one grouped list (board 3.4).
    return AnimatedSwitcher(
      duration: KuberMotion.levelOf(context) == MotionLevel.off
          ? Duration.zero
          : KuberMotion.fxFast,
      switchInCurve: KuberMotion.curveEffects,
      switchOutCurve: KuberMotion.curveEffects,
      child: KuberListRow(
        key: ValueKey(loading),
        onTap: loading ? null : onTap,
        leading: loading
            ? const KuberSkeleton(width: 36, height: 36)
            : account != null
                ? CategoryIcon.square(icon: icon, rawColor: color)
                : KuberIconTile(icon: icon, tone: KuberTone.neutral),
        title: loading ? '' : account?.name ?? context.l10n.selectAccountTitle,
        subtitle: sentenceCase(label),
        trailing: Icon(
          Icons.expand_more_rounded,
          size: 24,
          color: cs.onSurfaceVariant,
        ),
      ),
    );
  }
}
