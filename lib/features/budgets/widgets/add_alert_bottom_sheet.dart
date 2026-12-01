import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../settings/providers/settings_provider.dart';
import '../../../core/utils/formatters.dart' show CurrencyInputFormatter;
import '../data/budget.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

class AddAlertBottomSheet extends ConsumerStatefulWidget {
  final double budgetAmount;
  final List<BudgetAlert> existingAlerts;
  final Function(BudgetAlert) onAdd;

  const AddAlertBottomSheet({
    super.key,
    required this.budgetAmount,
    required this.existingAlerts,
    required this.onAdd,
  });

  @override
  ConsumerState<AddAlertBottomSheet> createState() =>
      _AddAlertBottomSheetState();
}

class _AddAlertBottomSheetState extends ConsumerState<AddAlertBottomSheet> {
  BudgetAlertType _type = BudgetAlertType.percentage;
  late final TextEditingController _controller;

  /// Amount alerts group their digits; parse without the commas.
  String get _raw => _controller.text.replaceAll(',', '');

  bool get _isIndian =>
      ref.read(formatterProvider).system == NumberSystem.indian;

  /// Percent has no grouping; amount does. Re-render the typed value for
  /// the new type.
  void _setType(BudgetAlertType t) {
    final raw = _raw;
    _controller.text =
        t == BudgetAlertType.amount ? CurrencyInputFormatter(isIndian: _isIndian).format(raw) : raw;
    setState(() => _type = t);
  }
  bool _enableNotification = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    // The provided code edit seems to be for a different widget (AddEditBudgetScreen)
    // as it references `widget.existingBudget` and `_amountController` which are not
    // part of AddAlertBottomSheet.
    // Applying only the line that is relevant and syntactically correct for this widget.
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _description {
    final value = double.tryParse(_raw) ?? 0;
    if (_type == BudgetAlertType.percentage) {
      return context.l10n.alertDesc(
        ref.watch(formatterProvider).formatPercentage(value),
      );
    } else {
      return context.l10n.alertDesc(
        ref.watch(formatterProvider).formatCurrency(value),
      );
    }
  }

  String? get _errorText {
    if (_controller.text.isEmpty) return context.l10n.enterValidValue;
    final value = double.tryParse(_raw);
    if (value == null || value <= 0) return context.l10n.enterValidValue;

    if (_type == BudgetAlertType.percentage) {
      if (value > 100) return context.l10n.percentageCannotExceed;
    } else {
      if (value > widget.budgetAmount) return context.l10n.amountExceedsBudget;
    }

    // Check for duplicates
    final isDuplicate = widget.existingAlerts.any(
      (a) => a.type == _type && a.value == value,
    );
    if (isDuplicate) return context.l10n.alertAlreadyExists;

    return null;
  }

  bool get _isValid => _errorText == null;

  void _submit() {
    if (!_isValid) return;

    final alert = BudgetAlert()
      ..type = _type
      ..value = double.parse(_raw)
      ..enableNotification = _enableNotification;

    widget.onAdd(alert);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final viewPadding = MediaQuery.of(context).viewPadding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(
        24,
        24,
        24,
        viewPadding > 0 ? viewPadding + 16 : 32,
      ),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.onSurfaceVariant.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(KuberShape.full),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.addAlertTitle,
                style: localeFont(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
              Material(
                color: cs.surfaceContainerHigh,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: KuberInkWell(
                  onTap: () => Navigator.pop(context),
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Icon(
                    Icons.close,
                    size: 18,
                    color: cs.onSurfaceVariant,
                  ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Alert type toggle
          Text(
            context.l10n.selectAlertType,
            style: localeFont(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            ),
            child: Row(
              children: [
                _buildToggleButton(
                  context.l10n.percentageType,
                  _type == BudgetAlertType.percentage,
                  () => _setType(BudgetAlertType.percentage),
                ),
                _buildToggleButton(
                  context.l10n.alertAmountType(
                    ref.watch(currencyProvider).symbol,
                  ),
                  _type == BudgetAlertType.amount,
                  () => _setType(BudgetAlertType.amount),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Input Box
          Container(
            padding: const EdgeInsets.symmetric(vertical: 28),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: IntrinsicWidth(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      textAlign: TextAlign.center,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        if (_type == BudgetAlertType.amount)
                          CurrencyInputFormatter(isIndian: _isIndian)
                        else
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*'),
                          ),
                      ],
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: "0",
                        hintStyle: TextStyle(
                          color: cs.onSurfaceVariant.withValues(alpha: 0.2),
                        ),
                      ),
                      style: localeFont(
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        color: cs.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _type == BudgetAlertType.percentage
                      ? '%'
                      : ref.watch(currencyProvider).symbol,
                  style: localeFont(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Description Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 20, color: cs.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _description,
                    style: localeFont(
                      fontSize: 14,
                      height: 1.5,
                      color: cs.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Notification Toggle
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHigh.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.notifications_active_outlined,
                  size: 24,
                  color: cs.onSurface,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    context.l10n.pushNotification,
                    style: localeFont(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: cs.onSurface,
                    ),
                  ),
                ),
                Switch(
                  value: _enableNotification,
                  onChanged: (v) => setState(() => _enableNotification = v),
                  activeThumbColor: cs.primary,
                  activeTrackColor: cs.primary.withValues(alpha: 0.3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Error Message Display
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _errorText != null && _controller.text.isNotEmpty
                ? Padding(
                    key: ValueKey(_errorText),
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Center(
                      child: Text(
                        _errorText!,
                        style: localeFont(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: cs.error,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),

          // CTA Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: _isValid ? _submit : null,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(KuberShape.medium),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    context.l10n.addAlert,
                    style: localeFont(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
          SizedBox(height: bottomInset),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected, VoidCallback onTap) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Material(
        color: isSelected ? cs.surface : Colors.transparent,
        borderRadius: BorderRadius.circular(KuberShape.medium),
        clipBehavior: Clip.antiAlias,
        child: KuberInkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: localeFont(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? cs.primary : cs.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
