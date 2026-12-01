import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/app_button.dart';
import 'onboarding_dots_indicator.dart';

class OnboardingNavBar extends StatelessWidget {
  final int currentPage;
  final VoidCallback? onBack;
  final VoidCallback onPrimary;
  final String primaryLabel;
  final bool showBack;

  /// Saving state: the primary button reads as disabled and drops its arrow.
  final bool busy;

  /// Dots shown (one per page of the flow).
  final int pageCount;

  /// Icon-only Back (the last page, where the primary label is long).
  final bool compactBack;

  /// False: the primary button is disabled (e.g. no pick yet).
  final bool primaryEnabled;

  /// False hides the dots (the first page, before the flow begins).
  final bool showDots;

  /// A second action in the outlined slot instead of Back ("Not now").
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  /// A centred line above the buttons naming what they decide
  /// ("Allow notifications"), so the buttons themselves can stay short.
  final String? caption;

  /// False drops the arrow after the label (the pages whose design has none,
  /// and until the last page's button is enabled).
  final bool showArrow;

  const OnboardingNavBar({
    super.key,
    required this.currentPage,
    required this.onPrimary,
    required this.primaryLabel,
    this.onBack,
    this.showBack = true,
    this.busy = false,
    this.pageCount = 4,
    this.compactBack = false,
    this.primaryEnabled = true,
    this.showDots = true,
    this.secondaryLabel,
    this.onSecondary,
    this.showArrow = true,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final second = secondaryLabel;
    final outlined = showBack || second != null;
    final backWidth = second != null
        ? 128.0
        : showBack
        ? (compactBack ? 56.0 : 112.0)
        : 0.0;
    final outlinedWidth = second != null ? 128.0 : (compactBack ? 56.0 : 112.0);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          KuberSpace.screenMargin,
          showDots ? KuberSpace.md : KuberSpace.xl,
          KuberSpace.screenMargin,
          KuberSpace.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              child: caption == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(bottom: KuberSpace.md),
                      child: Text(
                        caption!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(color: cs.onSurface),
                      ),
                    ),
            ),
            if (showDots) ...[
              OnboardingDotsIndicator(
                currentPage: currentPage,
                pageCount: pageCount,
              ),
              const SizedBox(height: KuberSpace.lg),
            ],
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    height: 56,
                    width: backWidth,
                    margin: EdgeInsets.only(
                      right: outlined ? KuberSpace.md : 0,
                    ),
                    child: ClipRect(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 180),
                        opacity: outlined ? 1 : 0,
                        // Natural width while the slot animates open; the
                        // ClipRect above hides the rest.
                        child: OverflowBox(
                          alignment: Alignment.centerLeft,
                          minWidth: outlinedWidth,
                          maxWidth: outlinedWidth,
                          child: AppButton(
                            type: AppButtonType.outline,
                            width: outlinedWidth,
                            horizontalPadding: 0,
                            fitLabel: true,
                            label: second ??
                                (compactBack ? '' : context.l10n.v711WelcomeBack),
                            icon: second != null ? null : Icons.arrow_back_rounded,
                            onPressed: outlined
                                ? (second != null ? onSecondary : onBack)
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: AppButton(
                      type: AppButtonType.primary,
                      fullWidth: true,
                      fitLabel: true,
                      label: primaryLabel,
                      icon: !busy && showArrow ? Icons.arrow_forward_rounded : null,
                      iconAfterLabel: true,
                      onPressed: primaryEnabled && !busy ? onPrimary : null,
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
}
