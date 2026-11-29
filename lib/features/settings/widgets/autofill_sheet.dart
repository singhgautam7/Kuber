import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/locale_font.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/category_icon.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../core/utils/icon_mapper.dart';
import '../../categories/providers/category_provider.dart';
import '../../transactions/providers/add_txn_prefs.dart';
import '../providers/settings_provider.dart';

/// The five autofill fields, in sheet order.
enum AutofillField { amount, category, account, note, tags }

bool autofillOn(AddTxnPrefs p, AutofillField f) => switch (f) {
      AutofillField.amount => p.autofillAmount,
      AutofillField.category => p.autofillCategory,
      AutofillField.account => p.autofillAccount,
      AutofillField.note => p.autofillNote,
      AutofillField.tags => p.autofillTags,
    };

AddTxnPrefs _withField(AddTxnPrefs p, AutofillField f, bool v) => switch (f) {
      AutofillField.amount => p.copyWith(autofillAmount: v),
      AutofillField.category => p.copyWith(autofillCategory: v),
      AutofillField.account => p.copyWith(autofillAccount: v),
      AutofillField.note => p.copyWith(autofillNote: v),
      AutofillField.tags => p.copyWith(autofillTags: v),
    };

String autofillFieldName(AppLocalizations l, AutofillField f) => switch (f) {
      AutofillField.amount => l.addSetFAmount,
      AutofillField.category => l.addSetFCategory,
      AutofillField.account => l.addSetFAccount,
      AutofillField.note => l.addSetFNote,
      AutofillField.tags => l.addSetFTags,
    };

/// Autofill from a suggestion (v7.1.0 board v71.B1): the example suggestion on
/// top and one switch per field. Each switch saves at once; Done closes.
class AutofillSheet extends ConsumerWidget {
  const AutofillSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        sheetAnimationStyle: kuberSheetStyle(context),
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        useRootNavigator: true,
        backgroundColor: Colors.transparent,
        builder: (_) => const AutofillSheet(),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final prefs = ref.watch(addTxnPrefsProvider);
    final fmt = ref.watch(formatterProvider);
    final amount = fmt.formatCurrency(627);
    final groceries = ref.watch(categoryListProvider.select((a) => a.valueOrNull
        ?.where((c) {
          final n = c.name.toLowerCase();
          return n == 'groceries' || n == l.addSetVCategory.toLowerCase();
        })
        .firstOrNull));
    final values = {
      AutofillField.amount: amount,
      AutofillField.category: l.addSetVCategory,
      AutofillField.account: l.addSetVAccount,
      AutofillField.note: l.addSetVNote,
      AutofillField.tags: l.addSetVTags,
    };
    const icons = {
      AutofillField.amount: Icons.payments_outlined,
      AutofillField.category: Icons.category_outlined,
      AutofillField.account: Icons.account_balance_wallet_outlined,
      AutofillField.note: Icons.notes_rounded,
      AutofillField.tags: Icons.sell_outlined,
    };
    final fade = KuberMotion.levelOf(context) == MotionLevel.off
        ? Duration.zero
        : KuberMotion.fxFast;

    void set(AutofillField f, bool v) {
      KuberHaptics.tick();
      ref.read(addTxnPrefsProvider.notifier).update(_withField(prefs, f, v));
    }

    return KuberBottomSheet(
      title: l.addSetAutofillRow,
      description: l.addSetSheetSub,
      actions: AppButton(
        label: l.addSetDone,
        type: AppButtonType.primary,
        fullWidth: true,
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: KuberSpace.sm),
            child: Text(l.addSetExampleLabel.toUpperCase(),
                style: sectionHeaderStyle(context)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: KuberSpace.lg, vertical: KuberSpace.md),
            decoration: BoxDecoration(
              color: cs.surfaceContainer,
              borderRadius: KuberShape.largeR,
              border: Border.all(color: cs.outlineVariant),
            ),
            child: Row(
              children: [
                // The user's own Groceries category colour and icon, so the
                // example reads as a transaction, not one of the switches below.
                if (groceries != null)
                  CategoryIcon.square(
                      icon: IconMapper.fromString(groceries.icon),
                      rawColor: Color(groceries.colorValue))
                else
                  const KuberIconTile(icon: Icons.local_grocery_store_outlined),
                const SizedBox(width: KuberSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.addSetExampleName,
                          style: tt.titleSmall!.copyWith(color: cs.onSurface)),
                      Text(l.addSetExampleSub(amount),
                          style: tt.bodySmall!
                              .copyWith(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: KuberSpace.lg),
          Padding(
            padding: const EdgeInsets.only(bottom: KuberSpace.sm),
            child: Text(l.addSetFieldsLabel.toUpperCase(),
                style: sectionHeaderStyle(context)),
          ),
          KuberGroup(children: [
            for (final f in AutofillField.values)
              _row(context, f, values[f]!, icons[f]!, autofillOn(prefs, f), fade, set),
          ]),
          const SizedBox(height: KuberSpace.md),
          KuberInfoLine(text: l.addSetNever),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, AutofillField f, String value, IconData icon,
      bool on, Duration fade, void Function(AutofillField, bool) set) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final sub = on ? l.addSetFills(value) : l.addSetLeftEmpty;
    return KuberListRow(
      key: ValueKey(f),
      minHeight: KuberSpace.listItem2,
      onTap: () => set(f, !on),
      leading: TweenAnimationBuilder<Color?>(
        tween: ColorTween(
            end: on ? cs.secondaryContainer : cs.surfaceContainerHigh),
        duration: fade,
        builder: (_, c, _) => KuberIconTile(
          icon: icon,
          color: c,
          iconColor: on ? cs.onSecondaryContainer : cs.onSurfaceVariant,
        ),
      ),
      title: autofillFieldName(l, f),
      below: AnimatedSwitcher(
        duration: fade,
        layoutBuilder: (cur, prev) => Stack(
          alignment: Alignment.centerLeft,
          children: [...prev, ?cur],
        ),
        child: Align(
          key: ValueKey(on),
          alignment: Alignment.centerLeft,
          child: Text(sub,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tt.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
        ),
      ),
      trailing: Switch(
        value: on,
        onChanged: (v) => set(f, v),
        activeTrackColor: cs.primary,
      ),
    );
  }
}
