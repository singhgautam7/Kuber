import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/motion/motion.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/l10n_ext.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../../shared/widgets/kuber_list.dart';
import '../../../../shared/widgets/sheet_button_section.dart';
import '../../../why_kuber/widgets/why_kuber_stage.dart' show DashedRRectPainter;
import '../../helpers/transaction_display.dart';
import 'linked_source.dart';
import '../../../../shared/widgets/kuber_ink_well.dart';

IconData linkedKindIcon(LinkedKind k) => switch (k) {
      LinkedKind.loan => Icons.home_work_rounded,
      LinkedKind.lent || LinkedKind.borrowed => Icons.handshake_rounded,
      LinkedKind.investment => Icons.show_chart_rounded,
    };

/// "Part of Home loan" banner (board v71.D1): source icon, context line, a
/// filled "Show in ..." button, and an optional "Updated from ..." line that
/// grows in when [updated] turns true.
class LinkedSourceBanner extends ConsumerWidget {
  const LinkedSourceBanner({
    super.key,
    required this.info,
    this.updated = false,
    this.showButton = true,
  });
  final LinkedSourceInfo info;
  final bool updated;
  final bool showButton;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final l = context.l10n;
    final big = MediaQuery.textScalerOf(context).scale(14) > 18;
    final title = info.isLedger ? l.linkedPartOfLedger : l.linkedPartOf(info.name);
    final line = info.context;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      decoration: BoxDecoration(
        color: cs.secondaryContainer,
        borderRadius: KuberShape.cardR,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              KuberIconTile(
                icon: linkedKindIcon(info.kind),
                color: cs.surface,
                iconColor: cs.onSecondaryContainer,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        maxLines: big ? null : 1,
                        overflow: big ? null : TextOverflow.ellipsis,
                        style: tt.titleSmall!
                            .copyWith(color: cs.onSecondaryContainer)),
                    if (line != null)
                      Text(line,
                          maxLines: big ? null : 1,
                          overflow: big ? null : TextOverflow.ellipsis,
                          style: tt.bodySmall!
                              .copyWith(color: cs.onSecondaryContainer)),
                  ],
                ),
              ),
            ],
          ),
          if (showButton) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: AppButton(
                label: linkedShowLabel(context, info),
                icon: Icons.open_in_new_rounded,
                type: AppButtonType.primary,
                height: 40,
                onPressed: () => openLinkedSource(context, ref, info),
              ),
            ),
          ],
          ExpandCollapse(
            expanded: updated,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                padding: const EdgeInsets.only(top: 8),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                        color: cs.onSecondaryContainer.withValues(alpha: .16)),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.sync_rounded,
                        size: 16, color: cs.onSecondaryContainer),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l.linkedUpdatedFrom(linkedSourceName(context, info)),
                        style: tt.bodySmall!
                            .copyWith(color: cs.onSecondaryContainer),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A value the source owns (edit page): calm look with a dashed outline and a
/// lock, full-contrast text. Tapping explains why (see [showLinkedWhySheet]).
class LockedField extends StatelessWidget {
  const LockedField({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    required this.onTap,
  });
  final String label;
  final String value;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      label: '$label, $value, ${context.l10n.linkedLocked}',
      excludeSemantics: true,
      child: CustomPaint(
        foregroundPainter: DashedRRectPainter(cs.outline, 16, 1),
        child: Material(
          color: cs.surfaceContainerLow,
          borderRadius: KuberShape.largeR,
          clipBehavior: Clip.antiAlias,
          child: KuberInkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 22, color: cs.onSurfaceVariant),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label,
                              style: tt.bodySmall!
                                  .copyWith(color: cs.onSurfaceVariant)),
                          Text(value,
                              style: tt.bodyLarge!
                                  .copyWith(color: cs.onSurface)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.lock_outline_rounded,
                        size: 18, color: cs.onSurfaceVariant),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _whyBody(BuildContext context, LinkedSourceInfo info, bool delete) {
  final l = context.l10n;
  final n = info.name;
  return switch (info.kind) {
    LinkedKind.loan => delete ? l.linkedWhyLoanDelete(n) : l.linkedWhyLoan(n),
    LinkedKind.lent => delete ? l.linkedWhyLentDelete(n) : l.linkedWhyLent(n),
    LinkedKind.borrowed =>
      delete ? l.linkedWhyBorrowedDelete(n) : l.linkedWhyBorrowed(n),
    LinkedKind.investment =>
      delete ? l.linkedWhyInvestmentDelete(n) : l.linkedWhyInvestment(n),
  };
}

/// "Change this in Home loan" / "Delete this in Home loan": why a locked
/// field or Delete does nothing here. [field] names the field tried. "Show in"
/// opens the source on top of the page that opened this sheet.
Future<void> showLinkedWhySheet(
  BuildContext context,
  WidgetRef ref,
  LinkedSourceInfo info, {
  String? field,
  bool delete = false,
}) {
  return showModalBottomSheet<void>(
    sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      final cs = Theme.of(sheetContext).colorScheme;
      final tt = Theme.of(sheetContext).textTheme;
      final l = sheetContext.l10n;
      final source = linkedSourceName(sheetContext, info);
      return KuberBottomSheet(
        showClose: false,
        actions: SheetButtonSection(
          padding: EdgeInsets.zero,
          primary: SheetAction(
            label: linkedShowLabel(sheetContext, info),
            icon: Icons.open_in_new_rounded,
            onPressed: () {
              Navigator.of(sheetContext, rootNavigator: true).pop();
              if (context.mounted) openLinkedSource(context, ref, info);
            },
          ),
          actions: [
            SheetAction(
              label: l.cancelLabel,
              icon: Icons.close_rounded,
              onPressed: () =>
                  Navigator.of(sheetContext, rootNavigator: true).pop(),
            ),
          ],
        ),
        bodyPadding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KuberIconTile(
              icon: delete ? Icons.delete_outline_rounded : Icons.lock_outline_rounded,
              size: 56,
              glyph: 28,
              circle: true,
            ),
            const SizedBox(height: 16),
            Text(
              delete ? l.linkedWhyDeleteTitle(source) : l.linkedWhyChangeTitle(source),
              style: tt.headlineSmall!.copyWith(color: cs.onSurface),
            ),
            const SizedBox(height: 16),
            Text(_whyBody(sheetContext, info, delete),
                style: tt.bodyLarge!.copyWith(color: cs.onSurfaceVariant)),
            if (field != null) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: KuberShape.mediumR,
                ),
                child: Text(l.linkedFieldLine(field),
                    style: tt.bodyMedium!.copyWith(color: cs.onSurfaceVariant)),
              ),
            ],
          ],
        ),
      );
    },
  );
}
