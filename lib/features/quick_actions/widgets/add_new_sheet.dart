import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import '../../../core/motion/motion.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../settings/providers/settings_provider.dart';
import '../data/add_action_catalog.dart';
import 'voice_add_tile.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

/// Opens the FAB long-press "Add new" sheet. The three core actions
/// (expense/income/transfer) always lead, the customizable tail comes from
/// [addMenuActionsProvider], and Voice add is always the last, full-width item.
Future<void> showAddNewSheet(BuildContext context) {
  KuberHaptics.longPress();
  return showModalBottomSheet<void>(
    sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const KuberBottomSheet(
      title: 'Add new',
      description: 'Choose what to log',
      child: _AddNewSheetBody(),
    ),
  );
}

class _AddNewSheetBody extends ConsumerWidget {
  const _AddNewSheetBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The sheet renders exactly the configured list, so it stays in sync with
    // the Customize Add Menu screen.
    final ids = addMenuWithCore(ref.watch(addMenuActionsProvider));
    final actions = ids.map(addActionById).whereType<AddActionMeta>().toList();

    // Board 3.2d: Edit Actions on top, the add actions as a 4-column grid of
    // 56 tiles in the accent container.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Screen readers reach Voice add first, though it is drawn last.
        Semantics(
          container: true,
          sortKey: const OrdinalSortKey(1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.push('/settings/add-menu');
                  },
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  label: const Text('Edit actions'),
                ),
              ),
              const SizedBox(height: KuberSpace.sm),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: KuberSpace.lg,
                crossAxisSpacing: KuberSpace.sm,
                // Taller cells as the font grows, so two-line labels never overflow.
          childAspectRatio:
              0.72 / MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0),
                children: [
                  for (final a in actions)
                    _AddActionRow(
                      meta: a,
                      onTap: () {
                        Navigator.of(context).pop();
                        context.push(a.route);
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: KuberSpace.xl),
        Semantics(
          container: true,
          sortKey: const OrdinalSortKey(0),
          child: VoiceAddTile(
            onTap: () {
              Navigator.of(context).pop();
              context.push('/quick-add?voice=1');
            },
          ),
        ),
      ],
    );
  }
}

class _AddActionRow extends StatelessWidget {
  final AddActionMeta meta;
  final VoidCallback onTap;

  const _AddActionRow({required this.meta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    // Every action in the default accent container (no income / expense
    // tint).
    final bg = cs.secondaryContainer;
    final fg = cs.onSecondaryContainer;
    return KuberInkWell(
      material: true,
      borderRadius: KuberShape.largeR,
      press: PressKind.card,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Ink(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: KuberShape.largeR,
            ),
            child: Icon(meta.icon, size: 24, color: fg),
          ),
          const SizedBox(height: KuberSpace.sm),
          Text(
            meta.label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium!.copyWith(color: cs.onSurface),
          ),
        ],
      ),
    );
  }
}
