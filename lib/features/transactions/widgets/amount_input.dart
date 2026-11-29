import 'package:flutter/material.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/kuber_chips.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../providers/add_txn_prefs.dart';
import '../../settings/providers/settings_provider.dart'
    show currencyProvider, formatterProvider, NumberSystem;
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/kuber_calculator.dart';

/// Shared amount input widget used by both normal and transfer forms.
/// Contains the large amount text field, currency symbol, calculator button,
/// and quick-add amount chips.
class AmountInput extends ConsumerWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final Color amountColor;

  const AmountInput({
    super.key,
    required this.controller,
    this.focusNode,
    required this.amountColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isIndian = ref.watch(formatterProvider).system == NumberSystem.indian;

    return Column(
      children: [
        Padding(
          // About half of the old 32 / 32: the amount gets room to breathe
          // without pushing the form down as far as before.
          padding: const EdgeInsets.only(
            top: KuberSpace.xl,
            bottom: KuberSpace.lg,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Amount — truly centered across full width
              RepaintBoundary(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [CurrencyInputFormatter(isIndian: isIndian)],
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: textTheme.displaySmall?.copyWith(color: amountColor),
                  decoration: InputDecoration(
                    hintText: '0',
                    hintStyle: textTheme.displaySmall?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                    isCollapsed: true,
                  ),
                ),
              ),
              // Currency symbol — pinned left
              Positioned(
                left: 0,
                child: Text(
                  ref.watch(currencyProvider).symbol,
                  style: textTheme.titleLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
              // Calculator button — pinned right
              Positioned(
                right: -4,
                child: AppIconButton(
                  icon: Icons.calculate_outlined,
                  semanticLabel: 'Calculator',
                  onPressed: () => _openCalculator(context, ref),
                ),
              ),
            ],
          ),
        ),
        // Quick amount chips (Configure add transaction): signed, hidden
        // when switched off. Height eases on spring.default, opacity on
        // fx.fast; the chips and their gap leave the tree once collapsed.
        _QuickAmounts(controller: controller, isIndian: isIndian),
      ],
    );
  }

  void _openCalculator(BuildContext context, WidgetRef ref) {
    FocusScope.of(context).unfocus();
    final isIndian = ref.read(formatterProvider).system == NumberSystem.indian;
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: (_) => KuberCalculator(
        initialValue:
            double.tryParse(controller.text.trim().replaceAll(',', '')) ?? 0,
        onConfirm: (result) {
          final unformattedText = result == result.truncateToDouble()
              ? result.toInt().toString()
              : result.toStringAsFixed(2);
          controller.value = CurrencyInputFormatter(isIndian: isIndian)
              .formatEditUpdate(
                TextEditingValue.empty,
                TextEditingValue(
                  text: unformattedText,
                  selection: TextSelection.collapsed(
                    offset: unformattedText.length,
                  ),
                ),
              );
        },
      ),
    ).then((_) {
      // Use WidgetsBinding to safely unfocus after sheet dismissal
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) FocusScope.of(context).unfocus();
      });
    });
  }
}

class _QuickAmounts extends ConsumerWidget {
  const _QuickAmounts({required this.controller, required this.isIndian});
  final TextEditingController controller;
  final bool isIndian;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (visible, amounts) = ref.watch(
      addTxnPrefsProvider.select((p) => (p.quickAmountsVisible, p.quickAmounts)),
    );
    final level = KuberMotion.levelOf(context);
    final off = level == MotionLevel.off;
    final curve = KuberMotion.spatialCurve(level, KuberMotion.defaultCurve);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: visible ? 1 : 0),
      duration: off ? Duration.zero : curve.settle,
      curve: curve.clamped,
      builder: (context, k, child) => k == 0
          ? const SizedBox.shrink()
          : ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: k,
                child: child,
              ),
            ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: visible ? 1 : 0),
        duration: off ? Duration.zero : KuberMotion.fxFast,
        curve: KuberMotion.curveEffects,
        builder: (context, o, child) => Opacity(opacity: o, child: child),
        child: Padding(
          padding: const EdgeInsets.only(top: KuberSpace.sm),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: KuberSpace.sm,
            runSpacing: KuberSpace.sm,
            children: [
              for (final delta in amounts)
                KuberChip(
                  label: '${delta < 0 ? '\u2212' : '+'}${delta.abs()}',
                  compact: true,
                  onTap: () => _apply(delta),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// + adds, minus takes away; the amount never goes below 0.
  void _apply(int delta) {
    final current =
        double.tryParse(controller.text.trim().replaceAll(',', '')) ?? 0;
    final next = (current + delta).clamp(0, double.infinity).toDouble();
    final text = next.truncateToDouble() == next
        ? next.toInt().toString()
        : next.toStringAsFixed(2);
    controller.value = CurrencyInputFormatter(isIndian: isIndian).formatEditUpdate(
      TextEditingValue.empty,
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      ),
    );
  }
}
