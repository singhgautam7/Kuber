import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_chips.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/kuber_loader.dart';
import '../../../shared/widgets/kuber_progress.dart';
import 'csv_import_core.dart';
import 'csv_import_engine.dart';
import 'import_flow_controller.dart';
import 'import_sheets.dart';

// v7.1.0 CSV import screens (boards v71.C1 to C3): pure views of an
// [ImportFlowState]. The screen wires the actions.

final _int = NumberFormat.decimalPattern('en_IN');
String fmtInt(int n) => _int.format(n);

String fmtSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).round()} KB';
  return '${(bytes / 1024 / 1024).toStringAsFixed(1)} MB';
}

class ImportFlowActions {
  final VoidCallback onCancel;
  final VoidCallback onImport;
  final VoidCallback onStop;
  final VoidCallback onHistory;
  final VoidCallback onDone;
  final VoidCallback onChooseAnother;
  final VoidCallback onDownloadTemplate;
  final VoidCallback onDownloadFailed;
  final ValueChanged<bool> onSkipChanged;
  const ImportFlowActions({
    required this.onCancel,
    required this.onImport,
    required this.onStop,
    required this.onHistory,
    required this.onDone,
    required this.onChooseAnother,
    required this.onDownloadTemplate,
    required this.onDownloadFailed,
    required this.onSkipChanged,
  });
}

/// Old fades out in fx.instant; new fades in fx.fast and rises 8 dp on
/// spring.default (Subtle: 4 dp on spring.subtle; Off: a 90 ms fade).
class ImportStepSwitcher extends StatelessWidget {
  final Object stepKey;
  final Widget child;
  const ImportStepSwitcher({
    super.key,
    required this.stepKey,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final level = KuberMotion.levelOf(context);
    final curve = KuberMotion.spatialCurve(level, KuberMotion.defaultCurve);
    final settle = level == MotionLevel.off
        ? KuberMotion.fxInstant
        : curve.settle;
    final dy = switch (level) {
      MotionLevel.expressive => 8.0,
      MotionLevel.subtle => 4.0,
      MotionLevel.off => 0.0,
    };
    final fadeEnd = (KuberMotion.fxFast.inMilliseconds / settle.inMilliseconds)
        .clamp(0.05, 1.0)
        .toDouble();
    return AnimatedSwitcher(
      duration: settle,
      reverseDuration: KuberMotion.fxInstant,
      layoutBuilder: (current, previous) =>
          Stack(children: [...previous, ?current]),
      transitionBuilder: (c, a) => AnimatedBuilder(
        animation: a,
        builder: (_, child) {
          final leaving = a.status == AnimationStatus.reverse;
          final fade = leaving
              ? a.value
              : Interval(
                  0,
                  fadeEnd,
                  curve: KuberMotion.curveEffects,
                ).transform(a.value);
          final rise = leaving ? 0.0 : (1 - curve.transform(a.value)) * dy;
          return Opacity(
            opacity: fade.clamp(0.0, 1.0),
            child: Transform.translate(offset: Offset(0, rise), child: child),
          );
        },
        child: c,
      ),
      child: KeyedSubtree(key: ValueKey(stepKey), child: child),
    );
  }
}

/// The whole flow: header, step body, pinned buttons.
class ImportFlowView extends StatelessWidget {
  final ImportFlowState state;
  final ImportFlowActions actions;
  const ImportFlowView({super.key, required this.state, required this.actions});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final step = state.step;
    final title = switch (step) {
      ImportStep.progress => l.csvImpImporting,
      ImportStep.result => l.csvImpResultTitle,
      ImportStep.preview => l.csvImpPreviewTitle,
      _ => l.csvImpPageTitle,
    };
    final body = switch (step) {
      ImportStep.loading => const _Loading(),
      ImportStep.unreadable => _Unreadable(state: state, actions: actions),
      ImportStep.preview => _Preview(state: state, actions: actions),
      ImportStep.progress => _Progress(state: state),
      ImportStep.result => _Result(state: state, actions: actions),
    };
    final bottom = _bottom(context, l);
    return Scaffold(
      backgroundColor: cs.surface,
      body: KuberHeaderPage(
        header: KuberAppBar(
          title: title,
          showBack: step != ImportStep.progress && step != ImportStep.result,
          showBrand: false,
        ),
        body: ImportStepSwitcher(stepKey: step, child: body),
      ),
      bottomNavigationBar: bottom == null
          ? null
          : ImportStepSwitcher(
              stepKey: 'b$step',
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  KuberSpace.screenMargin,
                  KuberSpace.md,
                  KuberSpace.screenMargin,
                  KuberSpace.lg + MediaQuery.of(context).viewPadding.bottom,
                ),
                child: bottom,
              ),
            ),
    );
  }

  Widget? _bottom(BuildContext context, AppLocalizations l) {
    switch (state.step) {
      case ImportStep.loading:
        return null;
      case ImportStep.unreadable:
        return null;
      case ImportStep.preview:
        final n = state.rowsToImport;
        final importBtn = AppButton(
          label: l.csvImpImportN(fmtInt(n), n),
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: actions.onImport,
        );
        final cancelBtn = AppButton(
          label: l.cancelLabel,
          type: AppButtonType.outline,
          fullWidth: _bigText(context),
          onPressed: actions.onCancel,
        );
        if (_bigText(context)) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              importBtn,
              const SizedBox(height: KuberSpace.sm),
              cancelBtn,
            ],
          );
        }
        return Row(
          children: [
            cancelBtn,
            const SizedBox(width: KuberSpace.md),
            Expanded(child: importBtn),
          ],
        );
      case ImportStep.progress:
        return AppButton(
          label: l.csvImpStop,
          type: AppButtonType.outline,
          fullWidth: true,
          onPressed: actions.onStop,
        );
      case ImportStep.result:
        final o = state.outcome!;
        final allFailed = _allFailed(o);
        if (o.rolledBack || o.error != null) {
          return AppButton(
            label: l.doneLabel,
            type: AppButtonType.primary,
            fullWidth: true,
            onPressed: actions.onDone,
          );
        }
        if (allFailed) {
          final another = AppButton(
            label: l.csvImpChooseAnother,
            type: AppButtonType.outline,
            fullWidth: true,
            onPressed: actions.onChooseAnother,
          );
          final done = AppButton(
            label: l.doneLabel,
            type: AppButtonType.primary,
            fullWidth: _bigText(context),
            onPressed: actions.onDone,
          );
          if (_bigText(context)) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                done,
                const SizedBox(height: KuberSpace.sm),
                another,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: another),
              const SizedBox(width: KuberSpace.md),
              done,
            ],
          );
        }
        return AppButton(
          label: l.csvImpGoHistory,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: actions.onHistory,
        );
    }
  }
}

bool _allFailed(ImportOutcome o) =>
    o.imported == 0 && o.failed.isNotEmpty && o.duplicates == 0 && !o.stopped;

bool _bigText(BuildContext c) => MediaQuery.textScalerOf(c).scale(1) > 1.3;

class _Scroll extends StatelessWidget {
  final List<Widget> children;
  final double gap;
  const _Scroll({required this.children, this.gap = KuberSpace.xl});

  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      KuberHeaderPage.sliverGap(),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          KuberSpace.screenMargin,
          KuberSpace.xs,
          KuberSpace.screenMargin,
          KuberSpace.xl,
        ),
        sliver: SliverList.separated(
          itemCount: children.length,
          separatorBuilder: (_, __) => SizedBox(height: gap),
          itemBuilder: (_, i) => children[i],
        ),
      ),
    ],
  );
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) => const Center(child: KuberLoader());
}

// ---------------------------------------------------------------------------
// Shared bits
// ---------------------------------------------------------------------------

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final Color? color;
  const _Stat({required this.value, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return KuberCard(
      padding: const EdgeInsets.all(KuberSpace.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge!.copyWith(
              color: color ?? cs.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Text(
            label,
            style: theme.textTheme.bodySmall!.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// A row of stats; stacked when the font is largest.
Widget _statRow(BuildContext context, List<Widget> stats) {
  if (_bigText(context)) {
    return Column(
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) const SizedBox(height: KuberSpace.sm),
          SizedBox(width: double.infinity, child: stats[i]),
        ],
      ],
    );
  }
  return IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) const SizedBox(width: KuberSpace.sm),
          Expanded(child: stats[i]),
        ],
      ],
    ),
  );
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final String text;
  final KuberTone tone;
  const _Banner({required this.icon, required this.text, required this.tone});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = kuberToneColors(context, tone);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: KuberSpace.lg,
        vertical: KuberSpace.md,
      ),
      decoration: BoxDecoration(color: bg, borderRadius: KuberShape.largeR),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: fg),
          const SizedBox(width: KuberSpace.md),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Unreadable files
// ---------------------------------------------------------------------------

class _Unreadable extends StatelessWidget {
  final ImportFlowState state;
  final ImportFlowActions actions;
  const _Unreadable({required this.state, required this.actions});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final kind = state.unreadable!;
    final missing = state.parsed?.missing ?? const <String>[];
    final (icon, title, body) = switch (kind) {
      UnreadableKind.notCsv => (
        Icons.description_outlined,
        l.csvImpNotCsv,
        l.csvImpNotCsvBody(state.fileName),
      ),
      UnreadableKind.empty => (
        Icons.inbox_rounded,
        l.csvImpEmptyTitle,
        l.csvImpEmptyBody(state.fileName),
      ),
      UnreadableKind.missingColumn => (
        Icons.table_rows_rounded,
        l.csvImpMissingTitle,
        l.csvImpMissingBody(state.fileName, missing.join(', ')),
      ),
    };
    return _Scroll(
      gap: KuberSpace.lg,
      children: [
        const SizedBox(height: KuberSpace.xl),
        Center(
          child: KuberIconTile(
            icon: icon,
            tone: KuberTone.error,
            size: 72,
            circle: true,
          ),
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall,
        ),
        Text(
          body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium!.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        if (kind == UnreadableKind.missingColumn)
          KuberGroup(
            children: [
              for (final c in kRequiredColumns)
                KuberListRow(
                  title: c,
                  trailing: _FoundPill(found: !missing.contains(c)),
                ),
            ],
          ),
        AppButton(
          label: l.downloadTemplate,
          icon: Icons.download_rounded,
          type: AppButtonType.outline,
          fullWidth: true,
          onPressed: actions.onDownloadTemplate,
        ),
        AppButton(
          label: l.csvImpChooseAnother,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: actions.onChooseAnother,
        ),
      ],
    );
  }
}

class _FoundPill extends StatelessWidget {
  final bool found;
  const _FoundPill({required this.found});
  @override
  Widget build(BuildContext context) => KuberPill(
    label: found ? context.l10n.csvImpFound : context.l10n.csvImpMissing,
    tone: found ? KuberTone.income : KuberTone.error,
  );
}

// ---------------------------------------------------------------------------
// Preview (v71.C1)
// ---------------------------------------------------------------------------

class _Preview extends StatelessWidget {
  final ImportFlowState state;
  final ImportFlowActions actions;
  const _Preview({required this.state, required this.actions});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final plan = state.plan!;
    final guessed = plan.guessedCount;
    final dups = plan.duplicateRows.length;
    final range = _range(l, plan);
    final exp = plan.expenses, inc = plan.incomes, tr = plan.transfers;
    final showDup = !state.override && dups > 0;

    String pair(int existing, int added) => existing == 0 && added == 0
        ? l.csvImpNone
        : added == 0
        ? l.csvImpNExisting(fmtInt(existing))
        : existing == 0
        ? l.csvImpNNew(fmtInt(added))
        : '${l.csvImpNExisting(fmtInt(existing))} · ${l.csvImpNNew(fmtInt(added))}';

    return _Scroll(
      children: [
        Row(
          children: [
            const KuberIconTile(
              icon: Icons.description_rounded,
              size: 48,
              radius: 14,
            ),
            const SizedBox(width: KuberSpace.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  Text(
                    l.csvImpNothingSaved(fmtSize(state.sizeBytes)),
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (state.override)
          _Banner(
            icon: Icons.warning_amber_rounded,
            text: l.importWipeWarning,
            tone: KuberTone.error,
          ),
        if (guessed > 0)
          _Banner(
            icon: Icons.help_outline_rounded,
            text: guessed == 1
                ? l.csvImpGuessOne
                : l.csvImpGuessMany(fmtInt(guessed)),
            tone: KuberTone.warning,
          ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KuberSectionHeader(title: l.csvImpSummary),
            _statRow(context, [
              _Stat(
                value: fmtInt(plan.parsed.rows.length),
                label: l.csvImpRowsFound,
              ),
              _Stat(value: range, label: l.csvImpDateRange),
            ]),
            const SizedBox(height: KuberSpace.sm),
            KuberCard(
              padding: const EdgeInsets.symmetric(
                horizontal: KuberSpace.lg,
                vertical: KuberSpace.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StackedBar(
                    parts: [
                      (exp, cs.error),
                      (inc, cs.tertiary),
                      (tr, cs.outline),
                    ],
                  ),
                  const SizedBox(height: KuberSpace.sm),
                  Wrap(
                    spacing: KuberSpace.lg,
                    runSpacing: 2,
                    children: [
                      _legend(theme, cs.error, l.csvImpNExpenses(fmtInt(exp))),
                      _legend(theme, cs.tertiary, l.csvImpNIncome(fmtInt(inc))),
                      _legend(
                        theme,
                        cs.outline,
                        l.csvImpNTransfers(fmtInt(tr)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: KuberSpace.sm),
            KuberGroup(
              children: [
                if (!state.override)
                  _kv(
                    context,
                    Icons.content_copy_rounded,
                    l.csvImpDuplicates,
                    fmtInt(dups),
                  ),
                _kv(
                  context,
                  Icons.category_rounded,
                  l.csvImpCategories,
                  pair(plan.existingCategories, plan.newCategories.length),
                ),
                _kv(
                  context,
                  Icons.sell_rounded,
                  l.csvImpTags,
                  pair(plan.existingTags, plan.newTags),
                ),
              ],
            ),
            if (showDup) ...[
              const SizedBox(height: KuberSpace.sm),
              KuberGroup(
                children: [
                  KuberListRow(
                    title: l.csvImpSkipDup,
                    subtitle: l.csvImpSkipDupSub,
                    subtitleLines: 3,
                    trailing: Switch(
                      value: state.skipDuplicates,
                      onChanged: actions.onSkipChanged,
                    ),
                    onTap: () => actions.onSkipChanged(!state.skipDuplicates),
                  ),
                ],
              ),
            ],
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KuberSectionHeader(
              title: l.csvImpAccountsHeader(fmtInt(plan.accounts.length)),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: KuberSpace.md),
              child: Text(
                l.csvImpAccountsHint,
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ),
            KuberGroup(
              children: [for (final a in plan.accounts) _AccountRow(plan: a)],
            ),
          ],
        ),
        if (plan.newCategories.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KuberSectionHeader(
                title: l.csvImpNewCategories(fmtInt(plan.newCategories.length)),
              ),
              Wrap(
                spacing: KuberSpace.sm,
                runSpacing: KuberSpace.sm,
                children: [
                  for (final c in plan.newCategories.take(24))
                    KuberChip(label: c, icon: Icons.add_rounded, shrink: true),
                  if (plan.newCategories.length > 24)
                    KuberChip(
                      label: l.csvImpAndMore(
                        fmtInt(plan.newCategories.length - 24),
                      ),
                    ),
                ],
              ),
            ],
          ),
      ],
    );
  }

  static String _range(AppLocalizations l, ImportPlan p) {
    final a = p.firstDate, b = p.lastDate;
    if (a == null || b == null) return '-';
    final f = DateFormat('d MMM yyyy');
    if (a.year == b.year && a.month == b.month && a.day == b.day) {
      return f.format(a);
    }
    final m = DateFormat('MMM yyyy');
    final sameMonth = a.year == b.year && a.month == b.month;
    return l.csvImpRange(
      sameMonth ? '${a.day}' : m.format(a),
      sameMonth ? f.format(b) : m.format(b),
    );
  }

  Widget _legend(ThemeData theme, Color dot, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text(
        text,
        style: theme.textTheme.bodySmall!.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );

  Widget _kv(BuildContext context, IconData icon, String k, String v) =>
      _kvRow(context, icon, k, v);
}

/// Label and value: value trailing, or under the label at the largest font.
Widget _kvRow(BuildContext context, IconData icon, String k, String v) {
  final theme = Theme.of(context);
  final big = _bigText(context);
  return KuberListRow(
    leading: Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
    title: k,
    titleLines: 2,
    subtitle: big ? v : null,
    trailing: big
        ? null
        : Text(
            v,
            style: theme.textTheme.titleSmall!.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
  );
}

class _StackedBar extends StatelessWidget {
  final List<(int, Color)> parts;
  const _StackedBar({required this.parts});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final live = parts.where((p) => p.$1 > 0).toList();
    return ClipRRect(
      borderRadius: KuberShape.fullR,
      child: SizedBox(
        height: 8,
        child: live.isEmpty
            ? ColoredBox(color: cs.outlineVariant)
            : Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < live.length; i++) ...[
                    if (i > 0) const SizedBox(width: 2),
                    Expanded(
                      flex: live[i].$1,
                      child: ColoredBox(color: live[i].$2),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  final AccountPlan plan;
  const _AccountRow({required this.plan});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final state = plan.matchName != null
        ? l.csvImpMatches(plan.matchName!)
        : l.csvImpNewAccount;
    return KuberListRow(
      minHeight: KuberSpace.listItem3,
      leading: KuberIconTile(icon: kindIcon(plan.kind)),
      title: plan.name,
      subtitle: l.csvImpAccountSub(fmtInt(plan.rows), state, plan.rows),
      subtitleLines: 2,
      below: Padding(
        padding: const EdgeInsets.only(top: KuberSpace.sm - 2),
        child: Wrap(
          spacing: KuberSpace.sm - 2,
          runSpacing: KuberSpace.xs,
          children: [
            KuberPill(label: kindLabel(l, plan.kind), tone: KuberTone.neutral),
            if (plan.guessed)
              KuberPill(label: l.csvImpGuessedPill, tone: KuberTone.warning),
            if (plan.matchId != null)
              KuberPill(label: l.csvImpExistingPill, tone: KuberTone.primary),
          ],
        ),
      ),
      trailing: const KuberChevron(),
      onTap: () => showImportAccountSheet(context, plan.key),
    );
  }
}

// ---------------------------------------------------------------------------
// Progress (v71.C2)
// ---------------------------------------------------------------------------

class _Progress extends StatelessWidget {
  final ImportFlowState state;
  const _Progress({required this.state});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final p = state.progress;
    final frac = p.total == 0 ? 0.0 : (p.done / p.total).clamp(0.0, 1.0);
    final elapsed = state.startedAt == null
        ? Duration.zero
        : DateTime.now().difference(state.startedAt!);
    // No estimate for a small file: under 2 s it is over before it helps.
    String? eta;
    if (elapsed >= const Duration(seconds: 2) &&
        p.done > 0 &&
        p.done < p.total) {
      final left = (elapsed.inMilliseconds * (p.total - p.done) / p.done / 1000)
          .ceil();
      eta = left < 5 ? l.csvImpFewSeconds : l.csvImpSecondsLeft('$left');
    }
    final num = theme.textTheme.headlineMedium!.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return _Scroll(
      children: [
        KuberCard(
          hero: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      l.csvImpNOfTotal(fmtInt(p.done), fmtInt(p.total)),
                      style: num,
                    ),
                  ),
                  Text(
                    '${(frac * 100).floor()}%',
                    style: theme.textTheme.titleMedium!.copyWith(
                      color: cs.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: KuberSpace.md),
              KuberLinearProgress(value: frac, height: 8, flat: true),
              if (eta != null) ...[
                const SizedBox(height: KuberSpace.sm),
                Text(
                  eta,
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        KuberGroup(
          children: [
            _count(
              context,
              Icons.check_circle_rounded,
              l.csvImpImported,
              p.imported,
            ),
            _count(
              context,
              Icons.content_copy_rounded,
              l.csvImpSkippedDup,
              p.duplicates,
            ),
            _count(context, Icons.error_rounded, l.csvImpFailedSoFar, p.failed),
          ],
        ),
        _Banner(
          icon: Icons.phone_android_rounded,
          text: state.override ? l.csvImpStopBodyAtomic : l.csvImpKeepOpen,
          tone: KuberTone.neutral,
        ),
      ],
    );
  }

  Widget _count(BuildContext context, IconData icon, String label, int n) =>
      _kvRow(context, icon, label, fmtInt(n));
}

// ---------------------------------------------------------------------------
// Result (v71.C3)
// ---------------------------------------------------------------------------

class _Result extends StatelessWidget {
  final ImportFlowState state;
  final ImportFlowActions actions;
  const _Result({required this.state, required this.actions});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final o = state.outcome!;
    final allFailed = _allFailed(o);
    final failedN = o.failed.length;

    final (Widget icon, String title, String? body) = o.rolledBack
        ? (
            _head(Icons.info_rounded, cs.onSurfaceVariant),
            l.csvImpNothingImported,
            l.obImportCancelled,
          )
        : o.error != null
        ? (
            _head(Icons.error_rounded, cs.error),
            l.csvImpNothingImported,
            l.importFailedMsg(o.error!),
          )
        : o.stopped
        ? (
            _head(Icons.pause_circle_rounded, cs.onSurfaceVariant),
            l.csvImpStopped,
            l.csvImpStoppedBody(fmtInt(o.imported), fmtInt(o.notImported), o.imported),
          )
        : allFailed
        ? (
            _head(Icons.error_rounded, cs.error),
            l.csvImpNothingImported,
            l.csvImpAllFailedBody,
          )
        : (
            _head(Icons.check_circle_rounded, cs.tertiary),
            l.csvImpFinished,
            failedN > 0
                ? (failedN == 1
                      ? l.csvImpOneFailed
                      : l.csvImpSomeFailed(fmtInt(failedN), failedN))
                : (o.imported > 0 ? l.csvImpAllImported : null),
          );

    // Failure groups (the warning group is imported rows, shown beneath).
    final byReason = <ImportReason, List<ParsedRow>>{};
    for (final r in o.failed) {
      byReason.putIfAbsent(r.failure!, () => []).add(r);
    }
    final order = [
      ImportReason.dateUnrecognised,
      ImportReason.amountInvalid,
      ImportReason.typeInvalid,
      ImportReason.transferAccountMissing,
      ImportReason.layoutUnknown,
    ];
    final groups = <(ImportReason, List<ParsedRow>)>[
      for (final r in order)
        if (byReason[r] != null) (r, byReason[r]!),
      if (o.warnings.isNotEmpty) (ImportReason.accountTypeInvalid, o.warnings),
    ];
    final cols = state.parsed?.headers.take(3).join(', ') ?? '';

    return _Scroll(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            icon,
            const SizedBox(height: KuberSpace.sm),
            Text(title, style: theme.textTheme.headlineSmall),
            if (body != null) ...[
              const SizedBox(height: KuberSpace.sm),
              Text(
                body,
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
        _statRow(context, [
          _Stat(
            value: fmtInt(o.imported),
            label: l.csvImpImported,
            color: cs.tertiary,
          ),
          _Stat(value: fmtInt(o.duplicates), label: l.csvImpSkippedDup),
          _Stat(
            value: fmtInt(failedN),
            label: l.csvImpFailed,
            color: failedN > 0 ? cs.error : cs.onSurface,
          ),
        ]),
        if (groups.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KuberSectionHeader(title: l.csvImpWhyFailed),
              KuberGroup(
                children: [
                  for (final g in groups)
                    Builder(
                      builder: (context) {
                        final warn = g.$1 == ImportReason.accountTypeInvalid;
                        final t = reasonTitle(l, g.$1, g.$2.length);
                        final h = reasonHint(l, g.$1, cols);
                        final ic = reasonIcon(g.$1);
                        final tone = warn ? KuberTone.warning : KuberTone.error;
                        return KuberListRow(
                          minHeight: 80,
                          leading: KuberIconTile(icon: ic, tone: tone),
                          title: t,
                          titleLines: 3,
                          subtitle: h,
                          subtitleLines: 3,
                          trailing: const KuberChevron(),
                          onTap: () => showImportGroupSheet(
                            context,
                            title: t,
                            hint: h,
                            overline: warn
                                ? l.csvImpGuessedOverline
                                : l.csvImpFailedOverline,
                            icon: ic,
                            tone: tone,
                            rows: g.$2,
                          ),
                        );
                      },
                    ),
                ],
              ),
            ],
          ),
        if (failedN > 0) ...[
          AppButton(
            label: l.csvImpDownloadFailed,
            icon: Icons.download_rounded,
            type: AppButtonType.normal,
            fullWidth: true,
            onPressed: actions.onDownloadFailed,
          ),
          KuberInfoLine(
            text: l.csvImpDownloadFailedSub,
            padding: EdgeInsets.zero,
          ),
        ],
      ],
    );
  }

  Widget _head(IconData i, Color c) => Align(
    alignment: Alignment.centerLeft,
    child: Icon(i, size: 32, color: c),
  );
}

String reasonTitle(AppLocalizations l, ImportReason r, int n) {
  final c = fmtInt(n);
  return switch (r) {
    ImportReason.dateUnrecognised => l.csvImpGDate(c, n),
    ImportReason.amountInvalid => l.csvImpGAmount(c, n),
    ImportReason.typeInvalid => l.csvImpGType(c, n),
    ImportReason.transferAccountMissing => l.csvImpGTransfer(c, n),
    ImportReason.accountTypeInvalid => l.csvImpGAccountType(c, n),
    ImportReason.layoutUnknown => l.csvImpGLayout(c, n),
  };
}

String reasonHint(AppLocalizations l, ImportReason r, String cols) =>
    switch (r) {
      ImportReason.dateUnrecognised => l.csvImpHDate,
      ImportReason.amountInvalid => l.csvImpHAmount,
      ImportReason.typeInvalid => l.csvImpHType,
      ImportReason.transferAccountMissing => l.csvImpHTransfer,
      ImportReason.accountTypeInvalid => l.csvImpHAccountType,
      ImportReason.layoutUnknown => l.csvImpHLayout(cols),
    };

IconData reasonIcon(ImportReason r) => switch (r) {
  ImportReason.dateUnrecognised => Icons.event_busy_rounded,
  ImportReason.amountInvalid => Icons.money_off_rounded,
  ImportReason.typeInvalid => Icons.help_outline_rounded,
  ImportReason.transferAccountMissing => Icons.swap_horiz_rounded,
  ImportReason.accountTypeInvalid => Icons.account_balance_wallet_rounded,
  ImportReason.layoutUnknown => Icons.table_rows_rounded,
};
