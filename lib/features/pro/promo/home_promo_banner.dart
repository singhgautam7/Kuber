import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/locale_font.dart';
import '../paywall/pro_state.dart';
import 'promo_code_sheet.dart';

/// Persistent banner above the monthly-net hero on the Home tab while a
/// promo is running. Fully dismissible via the X; never blocks Home. Once
/// dismissed it stays hidden until the next cold start (see
/// [promoBannerDismissedProvider]).
///
/// Round 2: the CTA no longer grants Pro locally. "Get code" opens
/// [showPromoCodeSheet], which hands off to Play Store's own redemption —
/// see the security note in `promo_code_sheet.dart`.
/// True while the Home promo banner would render. Shared with Home v2's
/// top slot (suggestions wait while a promo is visible).
final homePromoVisibleProvider = Provider<bool>((ref) {
  final isPro = ref.watch(kuberProStateProvider.select((s) => s.isPro));
  final promo = ref.watch(promoConfigProvider);
  final dismissed = ref.watch(promoBannerDismissedProvider);
  return promo != null && !isPro && !dismissed;
});

class HomePromoBanner extends ConsumerWidget {
  const HomePromoBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(homePromoVisibleProvider)) return const SizedBox.shrink();
    final promo = ref.watch(promoConfigProvider)!;

    final cs = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: KuberSpace.lg),
      padding: const EdgeInsets.fromLTRB(
        KuberSpace.lg,
        KuberSpace.md,
        KuberSpace.md,
        KuberSpace.md,
      ),
      decoration: BoxDecoration(
        color: cs.secondaryContainer,
        borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
        border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: cs.primary,
              borderRadius: BorderRadius.circular(KuberShape.small),
            ),
            child: Icon(
              Icons.workspace_premium_rounded,
              color: cs.onPrimary,
              size: 18,
            ),
          ),
          const SizedBox(width: KuberSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  promo.headline,
                  style: localeFont(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: cs.onSecondaryContainer,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  promo.message,
                  style: localeFont(
                    fontSize: 12,
                    color: cs.onSecondaryContainer.withValues(alpha: 0.85),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: KuberSpace.sm),
                // tap-exempt: text link
                GestureDetector(
                  onTap: () => showPromoCodeSheet(context, ref),
                  child: Text(
                    'Get code',
                    style: localeFont(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: cs.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () =>
                ref.read(promoBannerDismissedProvider.notifier).state = true,
            icon: Icon(
              Icons.close_rounded,
              size: 18,
              color: cs.onSecondaryContainer.withValues(alpha: 0.7),
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 28, height: 28),
          ),
        ],
      ),
    );
  }
}
