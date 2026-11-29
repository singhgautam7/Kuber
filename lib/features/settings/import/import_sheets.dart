import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/locale_font.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/kuber_chips.dart';
import '../../../shared/widgets/kuber_list.dart';
import 'csv_import_core.dart';
import 'csv_import_engine.dart';
import 'import_flow_controller.dart';

IconData kindIcon(AccountKind k) => switch (k) {
      AccountKind.bank => Icons.account_balance_rounded,
      AccountKind.cash => Icons.payments_rounded,
      AccountKind.wallet => Icons.account_balance_wallet_rounded,
      AccountKind.creditCard => Icons.credit_card_rounded,
      AccountKind.overdraft => Icons.money_off_rounded,
    };

String kindLabel(AppLocalizations l, AccountKind k) => switch (k) {
      AccountKind.bank => l.bankLabel,
      AccountKind.cash => l.cashLabel,
      AccountKind.wallet => l.walletLabel,
      AccountKind.creditCard => l.creditCardLabel,
      AccountKind.overdraft => l.accountTypeOverdraft,
    };

Future<void> _openSheet(BuildContext context, WidgetBuilder builder) =>
    showModalBottomSheet<void>(
      sheetAnimationStyle: kuberSheetStyle(context),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      builder: builder,
    );

// ---------------------------------------------------------------------------
// Account: type chips and "Add as"
// ---------------------------------------------------------------------------

Future<void> showImportAccountSheet(BuildContext context, String key) =>
    _openSheet(context, (_) => ImportAccountSheet(accountKey: key));

class ImportAccountSheet extends ConsumerStatefulWidget {
  final String accountKey;
  const ImportAccountSheet({super.key, required this.accountKey});

  @override
  ConsumerState<ImportAccountSheet> createState() => _ImportAccountSheetState();
}

class _ImportAccountSheetState extends ConsumerState<ImportAccountSheet> {
  // "An account I already have" picked but no account chosen yet.
  bool? _existingMode;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final st = ref.watch(importFlowProvider);
    final plan = st.plan!;
    final a = plan.planFor(widget.accountKey)!;
    final notifier = ref.read(importFlowProvider.notifier);
    final matched = a.matchId != null;
    final existingMode = _existingMode ?? matched;

    return KuberBottomSheet(
      leadingIcon: KuberIconTile(icon: kindIcon(a.kind), size: 48, radius: 14),
      subtitle: l.csvImpFromFile,
      title: a.name,
      description: l.csvImpNRows(a.rows.toString(), a.rows),
      actions: AppButton(
        label: l.doneLabel,
        type: AppButtonType.primary,
        fullWidth: true,
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KuberSectionHeader(title: l.csvImpType),
          Wrap(spacing: KuberSpace.sm, runSpacing: KuberSpace.sm, children: [
            for (final k in AccountKind.values)
              KuberChip(
                label: kindLabel(l, k),
                selected: a.kind == k,
                icon: a.kind == k ? null : kindIcon(k),
                // An account you already have brings its own type.
                dimmed: matched,
                onTap: matched ? null : () => notifier.setAccountKind(a.key, k),
              ),
          ]),
          if (a.guessed) ...[
            const SizedBox(height: KuberSpace.md),
            KuberInfoLine(
              icon: Icons.help_outline_rounded,
              text: _guessNote(l, plan, a),
              padding: EdgeInsets.zero,
            ),
          ],
          const SizedBox(height: KuberSpace.xl),
          KuberSectionHeader(title: l.csvImpAddAs),
          KuberGroup(children: [
            KuberListRow(
              leading: _radio(cs, !existingMode),
              title: l.csvImpANew,
              subtitle: l.csvImpKuberCreates(a.name),
              onTap: () {
                setState(() => _existingMode = false);
                notifier.useNewAccount(a.key);
              },
            ),
            KuberListRow(
              leading: _radio(cs, existingMode),
              title: l.csvImpAnExisting,
              subtitle: existingMode ? l.csvImpRowsGoBelow : l.csvImpPickBelow,
              onTap: () => setState(() => _existingMode = true),
            ),
          ]),
          if (existingMode && plan.existingAccounts.isNotEmpty) ...[
            const SizedBox(height: KuberSpace.xl),
            KuberSectionHeader(title: l.csvImpYourAccounts),
            KuberGroup(children: [
              for (final acc in plan.existingAccounts)
                KuberListRow(
                  selected: a.matchId == acc.id,
                  leading: KuberIconTile(icon: kindIcon(accountKindOf(acc))),
                  title: acc.name,
                  subtitle: kindLabel(l, accountKindOf(acc)),
                  trailing: a.matchId == acc.id
                      ? Icon(Icons.check_rounded,
                          size: 20, color: cs.onSecondaryContainer)
                      : null,
                  onTap: () => notifier.useExistingAccount(a.key, acc),
                ),
            ]),
          ],
        ],
      ),
    );
  }

  Widget _radio(ColorScheme cs, bool on) => Icon(
        on ? Icons.radio_button_checked_rounded : Icons.radio_button_unchecked_rounded,
        color: on ? cs.primary : cs.onSurfaceVariant,
      );

  String _guessNote(AppLocalizations l, ImportPlan plan, AccountPlan a) {
    final word = a.guessWord;
    if (word == null) return l.csvImpGuessNoteBank;
    final bad = plan.parsed.hasAccountTypeColumn;
    return bad ? l.csvImpGuessNoteBad(word) : l.csvImpGuessNote(word);
  }
}

// ---------------------------------------------------------------------------
// A group of failed rows
// ---------------------------------------------------------------------------

/// How many rows a group sheet lists before "and N more".
const kGroupSheetRows = 6;

Future<void> showImportGroupSheet(
  BuildContext context, {
  required String title,
  required String hint,
  required String overline,
  required IconData icon,
  required KuberTone tone,
  required List<ParsedRow> rows,
}) =>
    _openSheet(
      context,
      (_) => ImportGroupSheet(
        title: title,
        hint: hint,
        overline: overline,
        icon: icon,
        tone: tone,
        rows: rows,
      ),
    );

/// "Row 214" and the start of that row, first [kGroupSheetRows] then
/// "and N more".
class ImportGroupSheet extends StatelessWidget {
  final String title;
  final String hint;
  final String overline;
  final IconData icon;
  final KuberTone tone;
  final List<ParsedRow> rows;
  const ImportGroupSheet({
    super.key,
    required this.title,
    required this.hint,
    required this.overline,
    required this.icon,
    required this.tone,
    required this.rows,
  });

  static String rowStart(ParsedRow r) {
    final s = r.cells.take(6).join(', ');
    return s.length > 90 ? '${s.substring(0, 90)}...' : s;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final shown = rows.take(kGroupSheetRows).toList();
    return KuberBottomSheet(
      leadingIcon: KuberIconTile(icon: icon, tone: tone, size: 48, radius: 14),
      subtitle: overline,
      title: title,
      description: hint,
      child: KuberGroup(children: [
        for (final r in shown)
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: KuberSpace.lg, vertical: KuberSpace.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.csvImpRowN('${r.rowNumber}'),
                    style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(rowStart(r),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: monoFont(
                        fontSize: 12, color: cs.onSurfaceVariant, height: 1.4)),
              ],
            ),
          ),
        if (rows.length > shown.length)
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: KuberSpace.lg, vertical: KuberSpace.md),
            child: Text(l.csvImpAndMore('${rows.length - shown.length}'),
                style: theme.textTheme.bodyMedium!
                    .copyWith(color: cs.onSurfaceVariant)),
          ),
      ]),
    );
  }
}

// ---------------------------------------------------------------------------
// Template columns ("See the columns")
// ---------------------------------------------------------------------------

Future<void> showTemplateColumnsSheet(
  BuildContext context, {
  VoidCallback? onDownload,
}) =>
    _openSheet(context, (_) => TemplateColumnsSheet(onDownload: onDownload));

class TemplateColumnsSheet extends StatelessWidget {
  final VoidCallback? onDownload;
  const TemplateColumnsSheet({super.key, this.onDownload});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    // (column(s), requirement, example, requirement is "Required")
    final cols = <(String, String, String, bool)>[
      ('date', l.csvImpRequired, l.csvImpExDate, true),
      ('amount', l.csvImpRequired, '1240.50', true),
      ('type', l.csvImpRequired, l.csvImpExType, true),
      ('name', l.csvImpOptional, 'Weekly groceries', false),
      ('category', l.csvImpOptional, 'Groceries', false),
      ('account', l.csvImpOptional, 'HDFC Savings', false),
      ('account_type', l.csvImpOptionalNew,
          'bank, cash, wallet, credit_card, overdraft', false),
      ('from_account, to_account', l.csvImpTransfersTag, 'SBI NRI, Wallet', false),
      ('notes, tags, group', l.csvImpOptional, l.csvImpExTags, false),
      ('id, frequency', l.csvImpOptional, l.csvImpExIds, false),
    ];
    return KuberBottomSheet(
      title: l.csvImpColsTitle,
      description: 'kuber_template.csv',
      actions: onDownload == null
          ? null
          : AppButton(
              label: l.downloadTemplate,
              icon: Icons.download_rounded,
              type: AppButtonType.primary,
              fullWidth: true,
              onPressed: onDownload,
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KuberGroup(children: [
            for (final c in cols)
              Container(
                color: c.$1 == 'account_type'
                    ? cs.primary.withValues(alpha: 0.08)
                    : null,
                padding: const EdgeInsets.symmetric(
                    horizontal: KuberSpace.lg, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: KuberSpace.sm,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(c.$1,
                            style: monoFont(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: cs.onSurface)),
                        Text(c.$2,
                            style: theme.textTheme.labelSmall!.copyWith(
                                color: c.$4 ? cs.primary : cs.onSurfaceVariant)),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(c.$3,
                        style: theme.textTheme.bodySmall!
                            .copyWith(color: cs.onSurfaceVariant)),
                  ],
                ),
              ),
          ]),
          const SizedBox(height: KuberSpace.md),
          KuberInfoLine(
              text: l.csvImpColsNote, padding: EdgeInsets.zero),
        ],
      ),
    );
  }
}
