import 'package:flutter/material.dart';
import 'package:kuber/core/motion/route_styles.dart';

import '../../../core/services/home_widget_bridge.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/kuber_segmented_control.dart';
import '../../../shared/widgets/sheet_button_section.dart';
import '../../widget_editor/widgets/widget_settings_preview.dart';
import '../data/widget_catalog.dart';

/// Asks the launcher to pin [spec]'s widget (Android's pin request); when the
/// launcher cannot, explains how to add it by hand. True when a request went out.
Future<bool> pinWidget(BuildContext context, WidgetSpec spec) async {
  final supported = await HomeWidgetBridge.isPinSupported();
  final ok = supported && await HomeWidgetBridge.requestPin(spec.provider);
  if (!ok && context.mounted) _showFallback(context);
  return ok;
}

void _showFallback(BuildContext context) {
  final l = context.l10n;
  showDialog<void>(
    animationStyle: kuberDialogStyle(context),
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.wdgGalFallbackTitle),
      content: Text(l.wdgGalFallbackBody),
      actions: [TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(l.gotIt))],
    ),
  );
}

/// Opens the widget detail sheet for [spec]: the design at every size and
/// "Add to home screen".
Future<void> showWidgetDetailSheet(BuildContext context, WidgetSpec spec) {
  return showModalBottomSheet(
    sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _WidgetDetailSheet(spec: spec),
  );
}

class _WidgetDetailSheet extends StatefulWidget {
  const _WidgetDetailSheet({required this.spec});

  final WidgetSpec spec;

  @override
  State<_WidgetDetailSheet> createState() => _WidgetDetailSheetState();
}

class _WidgetDetailSheetState extends State<_WidgetDetailSheet> {
  late int _size = widget.spec.main;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final spec = widget.spec;
    final cs = Theme.of(context).colorScheme;
    return KuberBottomSheet(
      title: widgetName(l, spec.kind),
      description: widgetDesc(l, spec.kind),
      // ignore: sort_child_properties_last
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WidgetWallpaper(
            padding: KuberSpace.md,
            child: WidgetPreview(kind: spec.kind, size: spec.sizes[_size]),
          ),
          if (spec.sizes.length > 1) ...[
            const SizedBox(height: KuberSpace.lg),
            Text(l.wdgGalSizes.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium!.copyWith(letterSpacing: 0.8, color: cs.onSurfaceVariant)),
            const SizedBox(height: KuberSpace.sm),
            KuberSegmentedControl<int>(
              values: [for (var i = 0; i < spec.sizes.length; i++) i],
              labels: [for (final s in spec.sizes) sizeLabel(s)],
              selected: _size,
              onSelected: (i) => setState(() => _size = i),
            ),
          ],
          const SizedBox(height: KuberSpace.lg),
          Text(l.wdgGalNote, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
        ],
      ),
      actions: SheetButtonSection(
        padding: EdgeInsets.zero,
        primary: SheetAction(
          label: l.wdgGalAddHome,
          icon: Icons.add_to_home_screen_outlined,
          onPressed: () async {
            final navigator = Navigator.of(context);
            // The launcher shows its own confirmation; close the sheet once it was asked.
            if (await pinWidget(context, spec)) navigator.pop();
          },
        ),
      ),
    );
  }
}
