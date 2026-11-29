import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/kuber_button_group.dart';
import '../../../shared/widgets/kuber_form_widgets.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/sheet_button_section.dart';
import '../../../shared/widgets/timed_snackbar.dart';
import '../../transactions/providers/add_txn_prefs.dart';
import '../providers/settings_provider.dart';

/// "+500" / "−500" (the real minus sign).
String quickAmountLabel(int v) => v < 0 ? '−${-v}' : '+$v';

/// Digits only, six at most. A "-" anywhere (a pasted negative) is reported
/// through [onNegative] and dropped, so the toggle takes the sign.
class _ChipAmountFormatter extends TextInputFormatter {
  _ChipAmountFormatter(this.onNegative);
  final VoidCallback onNegative;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue old, TextEditingValue next) {
    if (next.text.contains('-') || next.text.contains('−')) onNegative();
    var t = next.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (t.length > 6) t = t.substring(0, 6);
    return TextEditingValue(
        text: t, selection: TextSelection.collapsed(offset: t.length));
  }
}

/// Quick amounts (v7.1.0 board v71.B2): one row per chip with a + / − toggle
/// and a whole-rupee field. Save stays off until all four are valid.
class QuickAmountsSheet extends ConsumerStatefulWidget {
  const QuickAmountsSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        sheetAnimationStyle: kuberSheetStyle(context),
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        useRootNavigator: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const QuickAmountsSheet(),
      );

  @override
  ConsumerState<QuickAmountsSheet> createState() => _QuickAmountsSheetState();
}

class _QuickAmountsSheetState extends ConsumerState<QuickAmountsSheet> {
  static const _n = 4;
  late final List<TextEditingController> _ctl;
  late final List<bool> _neg;
  late final List<_ChipAmountFormatter> _fmt;

  @override
  void initState() {
    super.initState();
    final cur = ref.read(addTxnPrefsProvider).quickAmounts;
    _ctl = [for (final v in cur) TextEditingController(text: '${v.abs()}')];
    _neg = [for (final v in cur) v < 0];
    _fmt = [
      for (var i = 0; i < _n; i++)
        _ChipAmountFormatter(() {
          if (!_neg[i]) setState(() => _neg[i] = true);
        }),
    ];
  }

  @override
  void dispose() {
    for (final c in _ctl) {
      c.dispose();
    }
    super.dispose();
  }

  int? _abs(int i) => int.tryParse(_ctl[i].text);

  /// Error for chip [i], or null. Duplicate = same sign and value as an
  /// earlier valid chip (+100 and −100 may coexist).
  String? _error(int i) {
    final l = context.l10n;
    final v = _abs(i);
    if (v == null) return l.addSetErrEmpty;
    if (v == 0) return l.addSetErrZero(ref.read(formatterProvider).formatCurrency(0));
    for (var j = 0; j < i; j++) {
      if (_abs(j) == v && _neg[j] == _neg[i]) return l.addSetErrDup('${j + 1}');
    }
    return null;
  }

  void _reset() {
    KuberHaptics.tick();
    setState(() {
      for (var i = 0; i < _n; i++) {
        _ctl[i].text = '${AddTxnPrefs.defaultQuickAmounts[i]}';
        _neg[i] = false;
      }
    });
  }

  void _save() {
    final vals = [for (var i = 0; i < _n; i++) _neg[i] ? -_abs(i)! : _abs(i)!];
    ref
        .read(addTxnPrefsProvider.notifier)
        .update(ref.read(addTxnPrefsProvider).copyWith(quickAmounts: List.unmodifiable(vals)));
    showKuberSnackBar(context, context.l10n.addSetSaved);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final symbol = ref.watch(formatterProvider.select((f) => f.currency.symbol));
    final errors = [for (var i = 0; i < _n; i++) _error(i)];
    final valid = errors.every((e) => e == null);
    // Lines the toggle up with the input, under the field label.
    final labelH = 8 + MediaQuery.textScalerOf(context).scale(16);

    return KuberBottomSheet(
      title: l.addSetSecQuick,
      description: l.addSetQaSub,
      actions: SheetButtonSection(
        padding: EdgeInsets.zero,
        primary: SheetAction(
          label: l.addSetSave,
          icon: Icons.check_rounded,
          onPressed: valid ? _save : null,
        ),
        actions: [
          SheetAction(
            label: l.addSetReset,
            icon: Icons.restart_alt_rounded,
            onPressed: _reset,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < _n; i++) ...[
            if (i > 0) const SizedBox(height: KuberSpace.md),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 28,
                  child: Padding(
                    padding: EdgeInsets.only(top: labelH),
                    child: KuberButtonGroup<bool>(
                      height: 56,
                      showCheck: false,
                      selected: _neg[i],
                      onChanged: (v) => setState(() => _neg[i] = v),
                      options: const [
                        KuberButtonOption(value: false, label: '+'),
                        KuberButtonOption(value: true, label: '−'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: KuberSpace.sm),
                Expanded(
                  flex: 72,
                  child: KuberTextField(
                    key: ValueKey('chip$i'),
                    label: l.addSetChip('${i + 1}'),
                    controller: _ctl[i],
                    prefixText: '$symbol ',
                    errorText: errors[i],
                    keyboardType: TextInputType.number,
                    inputFormatters: [_fmt[i]],
                    textInputAction:
                        i == _n - 1 ? TextInputAction.done : TextInputAction.next,
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: KuberSpace.md),
          KuberInfoLine(text: l.addSetQaNote),
        ],
      ),
    );
  }
}
