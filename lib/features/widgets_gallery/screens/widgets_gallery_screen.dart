import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_chips.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../widget_editor/widgets/widget_settings_preview.dart';
import '../data/widget_catalog.dart';
import '../widgets/widget_detail_sheet.dart';

/// Settings > Look and feel > Home screen widgets (route /more/widgets-gallery,
/// board F18). The 16 designs in four groups, each card showing the widget at
/// its default size; + asks the launcher to pin it and the card opens the
/// detail sheet with every size.
class WidgetsGalleryScreen extends StatefulWidget {
  const WidgetsGalleryScreen({super.key});

  @override
  State<WidgetsGalleryScreen> createState() => _WidgetsGalleryScreenState();
}

class _WidgetsGalleryScreenState extends State<WidgetsGalleryScreen> {
  /// null = All.
  WidgetGroup? _group;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final groups = _group == null ? WidgetGroup.values : [_group!];
    return Scaffold(
      body: KuberHeaderPage(
        header: KuberAppBar(title: l.wdgGalTitle, showBack: true),
        body: CustomScrollView(
          slivers: [
            KuberHeaderPage.sliverGap(),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(KuberSpace.lg, 0, KuberSpace.lg, KuberSpace.xxl),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Text(l.wdgGalSub('${kWidgetSpecs.length}'),
                      style: Theme.of(context).textTheme.bodyMedium!
                          .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  const SizedBox(height: KuberSpace.lg),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(children: [
                      KuberChip(label: l.wdgGalAll, selected: _group == null, onTap: () => setState(() => _group = null)),
                      for (final g in WidgetGroup.values) ...[
                        const SizedBox(width: KuberSpace.sm),
                        KuberChip(
                          label: widgetGroupName(l, g),
                          selected: _group == g,
                          onTap: () => setState(() => _group = g),
                        ),
                      ],
                    ]),
                  ),
                  const SizedBox(height: KuberSpace.lg),
                  for (final g in groups) ...[
                    KuberSectionHeader(title: widgetGroupName(l, g)),
                    for (final s in kWidgetSpecs.where((s) => s.group == g)) ...[
                      _WidgetCard(spec: s),
                      const SizedBox(height: KuberSpace.md),
                    ],
                    const SizedBox(height: KuberSpace.sm),
                  ],
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WidgetCard extends StatelessWidget {
  const _WidgetCard({required this.spec});

  final WidgetSpec spec;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;
    return KuberCard(
      padding: EdgeInsets.zero,
      onTap: () => showWidgetDetailSheet(context, spec),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(KuberSpace.md),
            child: WidgetWallpaper(
              padding: KuberSpace.md,
              child: WidgetPreview(kind: spec.kind, size: spec.defaultSize),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(KuberSpace.lg, 0, KuberSpace.md, KuberSpace.md),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Wrap(spacing: KuberSpace.sm, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    Text(widgetName(l, spec.kind), style: tt.titleMedium!.copyWith(color: cs.onSurface)),
                    if (spec.isNew) KuberPill(label: l.wdgGalNew, tone: KuberTone.primary),
                  ]),
                  Text(spec.sizes.map(sizeLabel).join(' · '), style: tt.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
                ]),
              ),
              AppIconButton(
                icon: Icons.add,
                kind: AppIconButtonKind.tonal,
                semanticLabel: l.wdgGalAddHome,
                onPressed: () => pinWidget(context, spec),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
