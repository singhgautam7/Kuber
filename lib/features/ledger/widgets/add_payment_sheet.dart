import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/kuber_calculator.dart';
import '../../accounts/providers/account_provider.dart';
import '../../settings/providers/settings_provider.dart'
    show currencyProvider, formatterProvider, NumberSystem;
import '../../transactions/widgets/account_picker_sheet.dart';
import '../data/ledger.dart';
import '../providers/ledger_provider.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import '../../../core/motion/pressable.dart';

class AddPaymentSheet extends ConsumerStatefulWidget {
  final Ledger ledger;

  const AddPaymentSheet({super.key, required this.ledger});

  @override
  ConsumerState<AddPaymentSheet> createState() => _AddPaymentSheetState();
}

class _AddPaymentSheetState extends ConsumerState<AddPaymentSheet> {
  final _amountController = TextEditingController();
  String? _selectedAccountId;
  DateTime _selectedDate = DateTime.now();

  double get _amount =>
      double.tryParse(_amountController.text.trim().replaceAll(',', '')) ?? 0;

  @override
  void initState() {
    super.initState();
    _selectedAccountId = widget.ledger.accountId;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final symbol = ref.watch(currencyProvider).symbol;
    final accounts = ref.watch(accountListProvider).valueOrNull ?? [];
    final selectedAccount = accounts
        .where((a) => a.id.toString() == _selectedAccountId)
        .firstOrNull;

    return KuberBottomSheet(
      title: context.l10n.recordPayment,
      subtitle: widget.ledger.personName.toUpperCase(),
      actions: AppButton(
        label: context.l10n.recordPaymentUpper,
        type: AppButtonType.primary,
        fullWidth: true,
        onPressed: _amount > 0 && _selectedAccountId != null
            ? () => _save(context)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Amount
          Text(
            context.l10n.amountUpper,
            style: localeFont(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              CurrencyInputFormatter(
                isIndian:
                    ref.watch(formatterProvider).system == NumberSystem.indian,
              ),
            ],
            style: localeFont(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: cs.onSurface,
            ),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: '0',
              hintStyle: localeFont(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: cs.onSurfaceVariant,
              ),
              prefixText: '$symbol ',
              prefixStyle: localeFont(
                fontSize: 22,
                fontWeight: FontWeight.w400,
                color: cs.onSurfaceVariant,
              ),
              suffixIcon: Pressable(
                kind: PressKind.iconButton,
                child: Container(
                  margin: const EdgeInsets.only(right: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(KuberShape.medium),
                    border: Border.all(color: cs.outlineVariant),
                  ),
                  child: KuberInkWell(
                    material: true,
                    borderRadius: BorderRadius.circular(KuberShape.medium),
                    onTap: () => _openCalculator(context),
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(Icons.calculate_outlined, color: cs.onSurfaceVariant),
                    ),
                  ),
                ),
              ),
              filled: true,
              fillColor: cs.surfaceContainerHighest,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(KuberShape.large),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Account
          Text(
            context.l10n.accountUpper,
            style: localeFont(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Pressable(
            kind: PressKind.card,
            child: Container(
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(KuberShape.medium),
              ),
              child: KuberInkWell(
                material: true,
                borderRadius: BorderRadius.circular(KuberShape.medium),
                onTap: () => _pickAccount(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          selectedAccount?.name ?? context.l10n.selectAccountTitle,
                          style: localeFont(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: selectedAccount != null
                                ? cs.onSurface
                                : cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: cs.onSurfaceVariant, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Date
          Text(
            context.l10n.dateUpper,
            style: localeFont(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Pressable(
            kind: PressKind.card,
            child: Container(
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(KuberShape.medium),
              ),
              child: KuberInkWell(
                material: true,
                borderRadius: BorderRadius.circular(KuberShape.medium),
                onTap: () => _pickDate(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: cs.onSurfaceVariant),
                      const SizedBox(width: 10),
                      Text(
                        DateFormat('MMM d, yyyy').format(_selectedDate),
                        style: localeFont(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openCalculator(BuildContext context) {
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      builder: (_) => KuberCalculator(
        initialValue: _amount,
        onConfirm: (result) {
          setState(() {
            _amountController.text = CurrencyInputFormatter(
              isIndian:
                  ref.read(formatterProvider).system == NumberSystem.indian,
            ).format(result == result.truncateToDouble()
                ? result.toInt().toString()
                : result.toStringAsFixed(2));
          });
        },
      ),
    );
  }

  void _pickAccount(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: cs.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      builder: (_) => AccountPickerSheet(
        selectedAccountId: int.tryParse(_selectedAccountId ?? ''),
        onSelected: (id) {
          setState(() => _selectedAccountId = id.toString());
          Navigator.pop(context);
        },
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _save(BuildContext context) {
    ref
        .read(ledgerListProvider.notifier)
        .addPayment(
          ledger: widget.ledger,
          amount: _amount,
          accountId: _selectedAccountId!,
          date: _selectedDate,
        );
    Navigator.pop(context);
  }
}
