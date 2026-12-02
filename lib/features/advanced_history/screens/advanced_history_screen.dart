import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/locale_font.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_menu.dart';
import '../../pro/paywall/pro_state.dart';
import '../providers/ah_providers.dart';
import '../widgets/charts/ah_charts_area.dart';
import '../widgets/common/ah_common.dart';
import '../widgets/dashboard/ah_action_row.dart';
import '../widgets/dashboard/ah_export_sheet.dart';
import '../widgets/dashboard/ah_kpi_row.dart';
import '../widgets/dashboard/ah_results.dart';
import '../widgets/dashboard/ah_start_screen.dart';
import '../widgets/help/ah_help_sheet.dart';
import '../widgets/saved/ah_change_bar.dart';
import '../widgets/saved/ah_save_sheet.dart';
import '../widgets/saved/ah_saved_sheet.dart';

/// Advanced History. Free users only ever see the Pro gate page and no query
/// provider is watched for them.
class AdvancedHistoryScreen extends ConsumerWidget {
  /// A saved view to open with (More search): applied once, as the Saved
  /// views sheet does.
  final int? savedId;
  const AdvancedHistoryScreen({super.key, this.savedId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasAccess =
        ref.watch(kuberProStateProvider.select((s) => s.hasProAccess));
    return hasAccess ? AhPage(savedId: savedId) : const AhGatePage();
  }
}

/// AH.1: the Pro gate page.
class AhGatePage extends StatelessWidget {
  const AhGatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final benefits = [l.ahdGateB1, l.ahdGateB2, l.ahdGateB3, l.ahdGateB4];

    Widget sampleRow(String name, double share) => Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Column(
            children: [
              Row(children: [
                Expanded(
                    child: Text(name,
                        style: tt.bodyMedium!.copyWith(color: cs.onSurface))),
                Text('${(share * 100).round()}%',
                    style: tt.bodySmall!
                        .copyWith(color: cs.onSurfaceVariant)),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: KuberShape.fullR,
                child: LinearProgressIndicator(
                  value: share,
                  minHeight: 4,
                  color: cs.primary,
                  backgroundColor: cs.surfaceContainerHighest,
                ),
              ),
            ],
          ),
        );

    return Scaffold(
      body: KuberHeaderPage(
        header: KuberAppBar(title: l.ahdTitle, showBack: true),
        body: ListView(
        padding: const EdgeInsets.fromLTRB(KuberSpace.screenMargin, 0,
            KuberSpace.screenMargin, KuberSpace.xxl),
        children: [
          KuberHeaderPage.gap(),
          const SizedBox(height: KuberSpace.sm),
          ExcludeSemantics(
            child: Container(
              padding: const EdgeInsets.all(KuberSpace.lg),
              decoration: BoxDecoration(
                color: cs.surfaceContainer,
                borderRadius: KuberShape.cardR,
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                            color: cs.secondaryContainer,
                            borderRadius: KuberShape.fullR),
                        alignment: Alignment.center,
                        child: Text('${l.ahdFilter}  3',
                            style: tt.labelLarge!
                                .copyWith(color: cs.onSecondaryContainer)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                          color: cs.surfaceContainerHigh,
                          borderRadius: KuberShape.fullR),
                      alignment: Alignment.center,
                      child: Text(l.ahdCategory,
                          style:
                              tt.labelLarge!.copyWith(color: cs.onSurface)),
                    ),
                  ]),
                  sampleRow(l.ahdCategory, 0.62),
                  sampleRow(l.ahdAccount, 0.38),
                  sampleRow(l.ahdTag, 0.21),
                  const SizedBox(height: KuberSpace.md),
                  Text(l.ahdGateSample,
                      style: tt.labelSmall!
                          .copyWith(color: cs.onSurfaceVariant)),
                ],
              ),
            ),
          ),
          const SizedBox(height: KuberSpace.xl),
          Container(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                  color: cs.tertiaryContainer, borderRadius: KuberShape.fullR),
              child: Text(l.ahdGatePill,
                  style: tt.labelMedium!
                      .copyWith(color: cs.onTertiaryContainer)),
            ),
          ),
          const SizedBox(height: KuberSpace.md),
          Text(l.ahdGateHeadline,
              style: tt.headlineSmall!.copyWith(color: cs.onSurface)),
          const SizedBox(height: KuberSpace.lg),
          for (final b in benefits)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.check_circle_outline_rounded,
                      size: 20, color: cs.primary),
                  const SizedBox(width: KuberSpace.md),
                  Expanded(
                    child: Text(b,
                        style: localeFont(
                            fontSize: 15,
                            color: cs.onSurfaceVariant,
                            height: 1.35)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: KuberSpace.xl),
          AppButton(
            label: l.ahdGateCta,
            type: AppButtonType.primary,
            fullWidth: true,
            onPressed: () => context.push('/pro'),
          ),
        ],
        ),
      ),
    );
  }
}

/// The real page (Pro): one scroll view with the app bar (scrolls away), then
/// the start screen or the dashboard. On the dashboard the action row pins
/// under the status bar and folds into one compact row as the page scrolls.
class AhPage extends ConsumerStatefulWidget {
  final int? savedId;
  const AhPage({super.key, this.savedId});

  @override
  ConsumerState<AhPage> createState() => _AhPageState();
}

class _AhPageState extends ConsumerState<AhPage> {
  @override
  void initState() {
    super.initState();
    AhViewNotifier.pageOpened(this);
    final id = widget.savedId;
    if (id != null) _applySaved(id);
  }

  Future<void> _applySaved(int id) async {
    final all = await ref.read(savedFiltersProvider.future);
    final f = all.where((v) => v.id == id).firstOrNull;
    if (f != null && mounted) ref.read(ahViewProvider.notifier).applySaved(f);
  }

  @override
  void dispose() {
    AhViewNotifier.pageClosed(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final isStart = ref.watch(ahViewProvider.select((v) => v.isStart));
    return Scaffold(
      body: KuberHeaderPage(
        header: KuberAppBar(
          title: l.ahdTitle,
          showBack: true,
          actions: const [_Overflow()],
        ),
        body: CustomScrollView(
          primary: false,
          slivers: [
            if (isStart) ...[
              KuberHeaderPage.sliverGap(),
              const AhStartScreen(key: ValueKey('start')),
            ] else
              ..._dashboard,
          ],
        ),
      ),
    );
  }
}

const _gutter = EdgeInsets.symmetric(horizontal: KuberSpace.screenMargin);

final _dashboard = <Widget>[
  KuberHeaderPage.sliverGap(),
  // Scrolls with the page: the floating header is the only sticky part.
  const SliverPersistentHeader(
    key: ValueKey('ah-action-header'),
    delegate: _ActionHeader(),
  ),
  SliverToBoxAdapter(
    child: Padding(padding: _gutter, child: AhChangeBar()),
  ),
  SliverToBoxAdapter(
    child: AhFadeIn(
      delay: Duration(milliseconds: 30),
      child: Padding(
        padding: EdgeInsets.only(bottom: KuberSpace.md),
        child: AhKpiRow(),
      ),
    ),
  ),
  AhChartsArea(),
  SliverPadding(
    padding: EdgeInsets.fromLTRB(
      KuberSpace.screenMargin,
      0,
      KuberSpace.screenMargin,
      KuberSpace.xxxl,
    ),
    sliver: AhResults(),
  ),
];

/// Action row 3a (two 56 dp rows). Not pinned (v7.0.0-c: the floating header
/// is the only sticky part): it folds into the compact 44 dp row as it scrolls
/// away under the header, the full row fading out and the compact one in.
class _ActionHeader extends SliverPersistentHeaderDelegate {
  const _ActionHeader();

  static const _top = KuberSpace.sm, _bottom = KuberSpace.md;

  @override
  double get maxExtent => _top + 56 + KuberSpace.sm + 56 + _bottom;

  @override
  double get minExtent => KuberSpace.sm + 44 + KuberSpace.sm;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final cs = Theme.of(context).colorScheme;
    final t = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final full = (1 - t * 1.8).clamp(0.0, 1.0);
    final compact = ((t - 0.45) / 0.55).clamp(0.0, 1.0);
    return ColoredBox(
      color: cs.surface,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Both rows stay mounted (Opacity 0 paints nothing) so scrolling
          // back never replays the full row's fade-in.
          Positioned(
            left: KuberSpace.screenMargin,
            right: KuberSpace.screenMargin,
            top: _top - shrinkOffset,
            child: Opacity(
              opacity: full,
              child: IgnorePointer(
                ignoring: t > 0.5,
                child: const AhFadeIn(child: AhActionRow()),
              ),
            ),
          ),
          Positioned(
            left: KuberSpace.screenMargin,
            right: KuberSpace.screenMargin,
            bottom: KuberSpace.sm,
            child: Opacity(
              opacity: compact,
              child: Transform.translate(
                offset: Offset(0, 6 * (1 - compact)),
                child: IgnorePointer(
                  ignoring: t <= 0.5,
                  child: const AhActionRow(
                    key: ValueKey('ah-action-compact'),
                    compact: true,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 1,
            child: Opacity(
              opacity: compact,
              child: ColoredBox(color: cs.outlineVariant),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(_ActionHeader oldDelegate) => false;
}

class _Overflow extends ConsumerWidget {
  const _Overflow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    // Watched so the count is loaded before the menu opens (a read of an
    // unwatched autoDispose stream gave "0 saved").
    final saved = ref.watch(
        savedFiltersProvider.select((a) => a.valueOrNull?.length ?? 0));
    return Builder(
      builder: (anchor) => AppIconButton(
        icon: Icons.more_vert_rounded,
        semanticLabel: l.ahdTitle,
        onPressed: () async {
          final v = ref.read(ahViewProvider);
          final n = v.isStart
              ? 0
              : (ref.read(ahKpisProvider).valueOrNull?.transactions ?? 0);
          final pick = await showKuberMenu<String>(
            context: anchor,
            minWidth: 240,
            entries: [
              KuberMenuEntry(
                  value: 'saved',
                  label: l.ahdMenuSaved,
                  subtitle: l.ahdSavedN(saved),
                  icon: Icons.bookmarks_outlined),
              KuberMenuEntry(
                  value: v.hasAnything ? 'save' : null,
                  label: l.ahdMenuSave,
                  icon: Icons.bookmark_add_outlined),
              KuberMenuEntry(
                  value: n > 0 ? 'export' : null,
                  label: l.ahdMenuExport,
                  subtitle: l.ahdTxnN(n),
                  icon: Icons.ios_share_rounded),
              if (v.hasAnything)
                KuberMenuEntry(
                    value: 'clear',
                    label: l.ahdMenuClear,
                    icon: Icons.filter_alt_off_outlined),
              const KuberMenuEntry.divider(),
              KuberMenuEntry(
                  value: 'help',
                  label: l.ahdMenuHelp,
                  icon: Icons.help_outline_rounded),
            ],
          );
          if (!context.mounted) return;
          switch (pick) {
            case 'saved':
              showAhSavedSheet(context);
            case 'save':
              showAhNameSheet(context, mode: AhNameMode.save);
            case 'export':
              showAhExportSheet(context);
            case 'clear':
              ahConfirmClearAll(context, ref);
            case 'help':
              showAhHelpSheet(context);
          }
        },
      ),
    );
  }
}
