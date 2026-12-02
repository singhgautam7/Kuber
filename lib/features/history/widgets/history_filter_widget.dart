import 'package:flutter/material.dart';
import '../../../shared/widgets/app_icon_button.dart';
import '../../../shared/widgets/kuber_chips.dart';
import '../../../shared/widgets/kuber_search_pill.dart';
import '../../../core/motion/motion.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/history_filter.dart';
import '../providers/history_filter_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/l10n_ext.dart';
import '../../tutorial/models/tutorial_step_keys.dart';

class HistoryFilterWidget extends ConsumerStatefulWidget {
  final VoidCallback onAdvancedTap;

  const HistoryFilterWidget({super.key, required this.onAdvancedTap});

  @override
  ConsumerState<HistoryFilterWidget> createState() =>
      _HistoryFilterWidgetState();
}

class _HistoryFilterWidgetState extends ConsumerState<HistoryFilterWidget> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  static const _pillKey = ValueKey('history-search');
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    // An applied query (set elsewhere) shows in the pill from the start.
    _searchController.text = ref.read(historyFilterProvider).searchQuery ?? '';
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    // Editing an applied query (tap into the pill) shows the apply tick again.
    if (_focusNode.hasFocus != _isSearching) {
      setState(() => _isSearching = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchToggle() {
    setState(() {
      _isSearching = true;
      final currentQuery = ref.read(historyFilterProvider).searchQuery;
      _searchController.text = currentQuery ?? '';
      _focusNode.requestFocus();
    });
  }

  void _onSearchCancel() {
    _searchController.clear();
    ref.read(historyFilterProvider.notifier).setSearchQuery(null);
    setState(() {
      _isSearching = false;
      _focusNode.unfocus();
    });
  }

  void _onSearchSubmit(String query) {
    ref
        .read(historyFilterProvider.notifier)
        .setSearchQuery(query.isEmpty ? null : query);
    _focusNode.unfocus();
    setState(() => _isSearching = false);
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(historyFilterProvider);
    final notifier = ref.read(historyFilterProvider.notifier);
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // Keep controller in sync when query changes externally (e.g. advanced filter apply / clear all)
    ref.listen<HistoryFilter>(historyFilterProvider, (prev, next) {
      if (prev?.searchQuery != next.searchQuery && !_focusNode.hasFocus) {
        _searchController.text = next.searchQuery ?? '';
      }
    });

    final hasSearchQuery =
        filter.searchQuery != null && filter.searchQuery!.isNotEmpty;

    // Board 3.5: Exp / Inc filter chips on the left; clear (only when
    // something is applied) and search on the right of them. The trailing
    // button is one persistent widget: filter (tune) normally, the accent
    // apply tick while the search field is being edited. Search grows a
    // KuberSearchPill out of the search icon, over the chips.
    final showPill = _isSearching || hasSearchQuery;
    final level = KuberMotion.levelOf(context);
    final off = level == MotionLevel.off;
    final expressive = level == MotionLevel.expressive;
    // Back: the keyboard (if up) closes first, by the system; then back
    // collapses the open search like the pill's own back arrow.
    return PopScope(
      canPop: !showPill,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && showPill) _onSearchCancel();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: KuberSpace.screenMargin,
          vertical: KuberSpace.xs,
        ),
        child: SizedBox(
          height: 48,
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: off
                      ? KuberMotion.reducedFade
                      : Duration(milliseconds: expressive ? 250 : 180),
                  // Same curve both ways: closing plays the opening backwards.
                  switchInCurve: off ? Curves.linear : Curves.easeOutCubic,
                  switchOutCurve: off ? Curves.linear : Curves.easeOutCubic,
                  // The pill paints above the chips, so closing uncovers them.
                  layoutBuilder: (current, previous) {
                    final all = [...previous, ?current];
                    bool pill(Widget w) => w.key == _pillKey;
                    return Stack(
                      alignment: AlignmentDirectional.centerEnd,
                      children: [
                        ...all.where((w) => !pill(w)),
                        ...all.where(pill),
                      ],
                    );
                  },
                  transitionBuilder: (child, a) {
                    final fade = FadeTransition(opacity: a, child: child);
                    if (off || child.key != _pillKey) return fade;
                    // Opaque for most of the move (fades only in the first
                    // 30%), so the chips never show through it.
                    return SizeTransition(
                      sizeFactor: a,
                      axis: Axis.horizontal,
                      alignment: AlignmentDirectional.centerEnd,
                      child: FadeTransition(
                        opacity: CurvedAnimation(
                          parent: a,
                          curve: const Interval(0, 0.3),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: showPill
                      ? KuberSearchPill(
                          key: _pillKey,
                          controller: _searchController,
                          focusNode: _focusNode,
                          hint: context.l10n.searchTransactionsHint,
                          backLabel: context.l10n.v711HistoryCancelSearch,
                          autofocus: false,
                          interceptBack: false,
                          onChanged: (_) {},
                          onClose: _onSearchCancel,
                          onSubmitted: _onSearchSubmit,
                        )
                      : Row(
                          key: const ValueKey('history-chips'),
                          children: [
                            Tooltip(
                              message: context.l10n.filterExpensesTooltip,
                              triggerMode: TooltipTriggerMode.longPress,
                              child: KuberChip(
                                label: context.l10n.filterExp,
                                compact: true,
                                showCheck: false,
                                selected: filter.types.contains('expense'),
                                onTap: () => notifier.setType('expense'),
                              ),
                            ),
                            const SizedBox(width: KuberSpace.sm),
                            Tooltip(
                              message: context.l10n.filterIncomeTooltip,
                              triggerMode: TooltipTriggerMode.longPress,
                              child: KuberChip(
                                label: context.l10n.filterInc,
                                compact: true,
                                showCheck: false,
                                selected: filter.types.contains('income'),
                                onTap: () => notifier.setType('income'),
                              ),
                            ),
                            const Spacer(),
                            Transform.translate(
                              offset: const Offset(4, 0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Clear grows / shrinks in instead of popping.
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 220),
                                    switchInCurve: Curves.easeOutCubic,
                                    switchOutCurve: Curves.easeInCubic,
                                    transitionBuilder: (child, anim) =>
                                        FadeTransition(
                                          opacity: anim,
                                          child: SizeTransition(
                                            axis: Axis.horizontal,
                                            sizeFactor: anim,
                                            child: ScaleTransition(
                                              scale: anim,
                                              child: child,
                                            ),
                                          ),
                                        ),
                                    child: filter.isEmpty
                                        ? const SizedBox.shrink(
                                            key: ValueKey('no-clear'),
                                          )
                                        : AppIconButton(
                                            key: const ValueKey('clear-filters'),
                                            icon: Icons.filter_alt_off_rounded,
                                            kind: AppIconButtonKind.danger,
                                            semanticLabel:
                                                context.l10n.clearFiltersTooltip,
                                            onPressed: () {
                                              notifier.clearAll();
                                              _searchController.clear();
                                            },
                                          ),
                                  ),
                                  AppIconButton(
                                    key: const ValueKey('search_icon'),
                                    icon: Icons.search_rounded,
                                    semanticLabel:
                                        context.l10n.searchTransactionsTooltip,
                                    onPressed: _onSearchToggle,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              Transform.translate(
                offset: const Offset(4, 0),
                child: AppIconButton(
                  key: TutorialStepKeys.historyFilterIcon,
                  icon: _isSearching ? Icons.check_rounded : Icons.tune_rounded,
                  kind: _isSearching
                      ? AppIconButtonKind.filled
                      : filter.isAdvanced
                          ? AppIconButtonKind.tonal
                          : AppIconButtonKind.standard,
                  animateColor: true,
                  semanticLabel: _isSearching
                      ? context.l10n.applySearchTooltip
                      : context.l10n.advancedFiltersTooltip,
                  badge: !_isSearching && filter.activeFiltersCount > 0
                      ? '${filter.activeFiltersCount}'
                      : null,
                  badgeColor: cs.primary,
                  onBadgeColor: cs.onPrimary,
                  onPressed: _isSearching
                      ? () => _onSearchSubmit(_searchController.text)
                      : widget.onAdvancedTap,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
