import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../transactions/providers/add_txn_prefs.dart';
import '../widgets/autofill_sheet.dart';
import '../widgets/quick_amounts_sheet.dart';
import '../widgets/settings_anchor.dart';
import '../widgets/settings_section.dart';

/// Configure add transaction (v7.1.0 board v71.B1): autofill from a suggestion
/// and the quick amount chips. Changes save at once; no live preview.
class ConfigureAddTransactionScreen extends ConsumerWidget {
  const ConfigureAddTransactionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final prefs = ref.watch(addTxnPrefsProvider);
    final notifier = ref.read(addTxnPrefsProvider.notifier);
    final on = [
      for (final f in AutofillField.values)
        if (autofillOn(prefs, f)) autofillFieldName(l, f).toLowerCase(),
    ];
    final defaults = AddTxnPrefs.defaultQuickAmounts.map(quickAmountLabel).join(', ');
    final isDefault = prefs.quickAmountsAreDefault;
    final visible = prefs.quickAmountsVisible;
    Widget divider() => Divider(height: 1, thickness: 1, color: cs.outlineVariant);

    return SettingsPageFrame(
      title: l.addSetTitle,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KuberSectionHeader(title: l.addSetSecAutofill),
              KuberGroup(children: [
                SettingsTile(
                  icon: Icons.auto_fix_high_rounded,
                  label: l.addSetAutofillRow,
                  subtitle: on.isEmpty ? l.addSetOff : l.addSetFills(on.join(', ')),
                  onTap: () => AutofillSheet.show(context),
                  trailing: const KuberChevron(),
                ),
              ]),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    KuberSpace.xs, KuberSpace.sm, KuberSpace.xs, 0),
                child: Text(l.addSetAutofillHint,
                    style: tt.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
              ),
            ],
          ),
        ),
        SettingsBlock(
          title: l.addSetSecQuick,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                KuberListRow(
                  title: l.addSetShowQuick,
                  subtitle: l.addSetShowQuickSub,
                  subtitleLines: 2,
                  onTap: () => notifier.update(prefs.copyWith(quickAmountsVisible: !visible)),
                  trailing: Switch(
                    value: visible,
                    onChanged: (v) => notifier.update(prefs.copyWith(quickAmountsVisible: v)),
                    activeTrackColor: cs.primary,
                  ),
                ),
                ExpandCollapse(
                  expanded: visible,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      divider(),
                      KuberListRow(
                        title: l.addSetAmounts,
                        subtitle: l.addSetTapChange,
                        onTap: () => QuickAmountsSheet.show(context),
                        trailing: const KuberChevron(),
                        below: Padding(
                          padding: const EdgeInsets.only(top: KuberSpace.sm),
                          child: Wrap(
                            spacing: KuberSpace.sm,
                            runSpacing: KuberSpace.sm,
                            children: [
                              for (final v in prefs.quickAmounts)
                                KuberPill(
                                  label: quickAmountLabel(v),
                                  tone: KuberTone.neutral,
                                ),
                            ],
                          ),
                        ),
                      ),
                      divider(),
                      Opacity(
                        opacity: isDefault ? 0.38 : 1,
                        child: KuberListRow(
                          title: l.addSetReset,
                          subtitle: isDefault ? l.addSetUsing(defaults) : l.addSetBackTo(defaults),
                          onTap: isDefault
                              ? null
                              : () {
                                  KuberHaptics.tick();
                                  notifier.update(prefs.copyWith(
                                      quickAmounts: AddTxnPrefs.defaultQuickAmounts));
                                },
                          trailing: Icon(Icons.restart_alt_rounded,
                              size: 20, color: isDefault ? cs.onSurfaceVariant : cs.primary),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
