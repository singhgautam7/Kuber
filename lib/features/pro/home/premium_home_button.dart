import 'package:flutter/material.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/locale_font.dart';
import '../../../../shared/widgets/kuber_skeleton.dart';
import '../../../core/utils/l10n_ext.dart';
import '../paywall/billing_ui_state.dart';
import '../paywall/pro_state.dart';
import '../trial/trial_reconcile.dart';
import '../trial/trial_state.dart';

/// Replaces the "Ask Kuber" pill in [HomeHeader] (Home tab only — every other
/// screen keeps `KuberAppBar` unchanged). Ask Kuber gets its own dedicated
/// home widget now (`AskKuberHomeWidget`), so the header's scarce real estate
/// goes to surfacing Pro status instead. Always taps through to `/pro`; the
/// paywall itself decides free vs status view.
///
/// Placement per review: sits at the extreme left of the header row (first
/// child), with the privacy-mode toggle and notification bell pushed to the
/// right — `Row(children: [PremiumHomeButton(), Spacer(), _PrivacyToggle(),
/// _NotificationBell()])` in `home_header.dart`. Previously "Ask Kuber" sat
/// between those two icons on the right; that slot is retired along with
/// the pill itself.
class PremiumHomeButton extends ConsumerWidget {
  const PremiumHomeButton({super.key});

  /// Skeleton -> badge (and label changes) cross-fade instead of popping in.
  static Widget _fade(Widget child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.centerLeft,
          children: [...previous, ?current],
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    // While entitlement is still resolving on cold start, show a pill-shaped
    // loader instead of guessing a tier (which would flash "Kuber Pro" at a
    // user who actually has Pro).
    if (ref.watch(proBootstrapLoadingProvider)) {
      return _fade(
        const KuberSkeleton(
          key: ValueKey('pro-skeleton'),
          width: 96,
          height: 32,
          borderRadius: KuberShape.full,
        ),
      );
    }

    final proState = ref.watch(kuberProStateProvider);

    // "Pro User", not a bare "PRO": reads as a status, not another upsell.
    final trial = proState.isPro ? null : ref.watch(proTrialProvider);
    final inTrial = trial != null && trial.isActive;
    // Ticks features from existing data once per session (after on-open).
    if (inTrial) ref.watch(trialReconcileProvider);
    final label = proState.isPro
        ? 'Pro User'
        : inTrial
            ? (trial.isLastDay
                ? context.l10n.trialBadgeLast
                : context.l10n.trialBadge('${trial.daysLeft}'))
            : 'Kuber Pro';

    // Board 3.2d: 32 pill, primaryContainer, workspace_premium + labelLarge.
    final bg = cs.primaryContainer;
    final fg = cs.onPrimaryContainer;

    return _fade(Semantics(
      key: ValueKey(label),
      button: true,
      label: label,
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: KuberInkWell(
          // Always the Pro page, trial or not (the checklist sheet opens from
          // "Explore Pro features" there). Guarded by premium_home_button_test.
          onTap: () => context.push('/pro'),
          child: Container(
            height: 32,
            padding: const EdgeInsets.only(left: 8, right: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.workspace_premium_rounded, size: 18, color: fg),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: localeFont(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.1,
                    color: fg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
