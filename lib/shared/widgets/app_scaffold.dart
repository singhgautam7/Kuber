import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/accounts/providers/account_provider.dart';
import '../../features/categories/providers/category_provider.dart';
import '../../features/settings/providers/settings_provider.dart'
    show settingsProvider, navBarStyleProvider, SwipeMode, NavBarStyle;
import '../../features/history/providers/selection_provider.dart';
import '../../features/quick_actions/widgets/add_new_sheet.dart';
import '../../features/quick_actions/widgets/quick_actions_sheet.dart';
import '../../core/motion/motion.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/breakpoints.dart';
import 'kuber_nav_bar.dart';
import 'kuber_shape_loader.dart';
import 'kuber_ink_well.dart';

final currentShellTabIndexProvider = StateProvider<int>((ref) => 0);

class AppScaffold extends ConsumerStatefulWidget {
  final StatefulNavigationShell? navigationShell;
  final List<Widget> children;

  const AppScaffold({
    super.key,
    this.navigationShell,
    this.children = const [],
  });

  @override
  ConsumerState<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends ConsumerState<AppScaffold> {
  bool _isAnimatingProgrammatically = false;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.navigationShell?.currentIndex ?? 0,
      // Never restore an old page from PageStorage on a remount: the shell
      // branch decides the page (a stale restore showed Home under a
      // selected More tab).
      keepPage: false,
    );
    // Pre-warm keepAlive providers so form sheets find data in cache
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(allAccountsProvider.future).ignore();
      ref.read(categoryListProvider.future).ignore();
    });
  }

  @override
  void dispose() {
    _staleFlagTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  bool _reconcileQueued = false;
  Timer? _staleFlagTimer;

  /// The shell branch is the source of truth for the page. Once the pager is
  /// at rest, a page that differs from the selected tab snaps to it, and a
  /// programmatic-animation flag left over from an interrupted animation is
  /// cleared. Cheap: one comparison after a frame, nothing while scrolling.
  void _queueReconcile() {
    if (_reconcileQueued) return;
    _reconcileQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reconcileQueued = false;
      if (!mounted || !_pageController.hasClients) return;
      final pos = _pageController.position;
      if (pos.isScrollingNotifier.value) {
        // Check again once this scroll ends.
        void onEnd() {
          if (pos.isScrollingNotifier.value) return;
          pos.isScrollingNotifier.removeListener(onEnd);
          if (mounted) _queueReconcile();
        }
        pos.isScrollingNotifier.addListener(onEnd);
        return;
      }
      if (_isAnimatingProgrammatically) {
        // A far-tab slide jumps next door, then animates a frame later; give
        // it time before treating the flag as stale.
        _staleFlagTimer ??= Timer(const Duration(milliseconds: 600), () {
          _staleFlagTimer = null;
          if (!mounted) return;
          _isAnimatingProgrammatically = false;
          _queueReconcile();
        });
        return;
      }
      final idx = widget.navigationShell?.currentIndex;
      final page = _pageController.page?.round();
      if (idx != null && page != null && page != idx) {
        _pageController.jumpToPage(idx);
      }
    });
  }

  @override
  void didUpdateWidget(AppScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.navigationShell == null || oldWidget.navigationShell == null) {
      return;
    }
    if (widget.navigationShell!.currentIndex !=
        oldWidget.navigationShell!.currentIndex) {
      // Defer the provider mutation until after the current build phase to
      // avoid `Tried to modify a provider while the widget tree was building`
      // when GoRouter swaps the shell branch (e.g. View Transactions from
      // the home accounts sheet routes us to the History tab mid-build).
      final newIndex = widget.navigationShell!.currentIndex;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(currentShellTabIndexProvider.notifier).state = newIndex;
      });
      if (_pageController.hasClients &&
          _pageController.page?.round() !=
              widget.navigationShell!.currentIndex) {
        final currentPage = _pageController.page?.round() ?? 0;
        final targetIndex = widget.navigationShell!.currentIndex;
        final distance = (targetIndex - currentPage).abs();
        if (distance > 1) {
          _isAnimatingProgrammatically = true;
          final jumpTo = targetIndex > currentPage
              ? targetIndex - 1
              : targetIndex + 1;
          _pageController.jumpToPage(jumpTo);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            _pageController
                .animateToPage(
                  targetIndex,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                )
                .then((_) {
                  _isAnimatingProgrammatically = false;
                });
          });
        } else {
          _pageController.animateToPage(
            targetIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
    }
  }

  void _onTabTapped(int index) {
    if (widget.navigationShell == null) return;
    if (index == widget.navigationShell!.currentIndex) {
      _scrollTabToTop(index);
      return;
    }

    ref.read(transactionSelectionProvider.notifier).clear();
    ref.read(currentShellTabIndexProvider.notifier).state = index;

    widget.navigationShell!.goBranch(
      index,
      initialLocation: index == widget.navigationShell!.currentIndex,
    );
    if (_pageController.hasClients) {
      final currentPage = _pageController.page?.round() ?? 0;
      final distance = (index - currentPage).abs();
      if (distance > 1) {
        _isAnimatingProgrammatically = true;
        final jumpTo = index > currentPage ? index - 1 : index + 1;
        _pageController.jumpToPage(jumpTo);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _pageController
              .animateToPage(
                index,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              )
              .then((_) {
                _isAnimatingProgrammatically = false;
              });
        });
      } else {
        _pageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  /// Re-tapping the active tab scrolls it back to the top: the outermost
  /// vertical scroll view of the branch's topmost route, whichever controller
  /// it uses (History has its own for paging). Runs only on the tap, and the
  /// walk stops at the first vertical scroll view near the top of the page.
  void _scrollTabToTop(int index) {
    final nav = widget.navigationShell!.route.branches[index].navigatorKey.currentContext;
    if (nav == null) return;
    // Each route wraps its page in a PrimaryScrollController; the last one
    // found is the route on top.
    Element? route;
    void findRoute(Element e) {
      if (e.widget is PrimaryScrollController) {
        route = e;
        return;
      }
      e.visitChildren(findRoute);
    }

    nav.visitChildElements(findRoute);
    ScrollPosition? pos;
    void findScrollable(Element e) {
      if (pos != null) return;
      if (e is StatefulElement && e.state is ScrollableState) {
        final s = e.state as ScrollableState;
        if (axisDirectionToAxis(s.axisDirection) == Axis.vertical) {
          pos = s.position;
          return;
        }
      }
      e.visitChildren(findScrollable);
    }

    route?.visitChildren(findScrollable);
    final p = pos;
    if (p == null || p.pixels <= p.minScrollExtent) return;
    // Going back up lays out every row on the way (a list of varying row
    // heights can't skip them), so never jump: a jump does it all in one
    // frame. Longer trips get more frames and an even-speed curve keeps the
    // rows per frame small.
    final screens = (p.pixels - p.minScrollExtent) / p.viewportDimension;
    final ms = (250 + screens * 40).clamp(250, 800).round();
    p.animateTo(p.minScrollExtent, duration: Duration(milliseconds: ms), curve: Curves.easeInOutSine);
  }

  void _onPageChanged(int index) {
    if (_isAnimatingProgrammatically) return;
    if (widget.navigationShell == null) return;
    if (index == widget.navigationShell!.currentIndex) return;
    ref.read(transactionSelectionProvider.notifier).clear();
    ref.read(currentShellTabIndexProvider.notifier).state = index;
    widget.navigationShell!.goBranch(index);
  }

  void _onAddTapped() => context.push('/add-transaction');

  /// FAB / add-button long-press → the Add New sheet (add-entry shortcuts).
  void _openAddMenu() => showAddNewSheet(context);

  /// Nav-tab long-press → the Quick Actions sheet (controls + shortcuts).
  void _openQuickActions() => showQuickActionsSheet(context);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    if (widget.navigationShell == null) {
      return const Scaffold(body: Center(child: KuberShapeLoader()));
    }
    final currentIndex = widget.navigationShell!.currentIndex;
    _queueReconcile();
    if (ref.read(currentShellTabIndexProvider) != currentIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(currentShellTabIndexProvider.notifier).state = currentIndex;
      });
    }

    final isSelectionMode = ref.watch(isSelectionModeProvider);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= KuberBreakpoints.smallTablet;

    // Only watch the two fields this scaffold actually renders with —
    // watching the whole settings state would rebuild the app shell on any
    // settings change (theme, currency, etc.).
    final swipeMode = ref.watch(
      settingsProvider.select(
        (s) => s.valueOrNull?.swipeMode ?? SwipeMode.changeTabs,
      ),
    );
    final navBarStyle = ref.watch(navBarStyleProvider);

    final animatedContent = swipeMode == SwipeMode.changeTabs
        ? PageView(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            children: widget.children,
          )
        // The branches themselves: this scaffold already sits inside the shell.
        : IndexedStack(index: currentIndex, children: widget.children);

    Widget content;
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    if (isWide) {
      content = Scaffold(
        backgroundColor: cs.surface,
        body: Row(
          children: [
            KuberNavRail(
              currentIndex: currentIndex,
              onTabTapped: _onTabTapped,
              onAddTapped: _onAddTapped,
            ),
            Expanded(child: animatedContent),
          ],
        ),
      );
    } else if (navBarStyle == NavBarStyle.modern) {
      content = Scaffold(
        backgroundColor: cs.surface,
        extendBody: true,
        body: animatedContent,
        bottomNavigationBar: _ModernNavBar(
          currentIndex: currentIndex,
          onTap: _onTabTapped,
          onTabLongPress: _openQuickActions,
          onAddTapped: _onAddTapped,
          onAddLongPress: _openAddMenu,
          isSelectionMode: isSelectionMode,
          isKeyboardOpen: isKeyboardOpen,
        ),
      );
    } else {
      content = Scaffold(
        backgroundColor: cs.surface,
        body: animatedContent,
        floatingActionButton: currentIndex != 3
            ? _FabVisibility(
                hidden: isSelectionMode || isKeyboardOpen,
                child: KuberNavFab(
                  onTap: _onAddTapped,
                  onLongPress: _openAddMenu,
                ),
              )
            : null,
        bottomNavigationBar: _KuberAnimatedNavBar(
          currentIndex: currentIndex,
          onTap: _onTabTapped,
          onTabLongPress: _openQuickActions,
        ),
      );
    }

    // PopScope(canPop: false) signals the NavigationNotification system
    // so that _WidgetsAppState calls setFrameworkHandlesBack(true) on
    // Android 13+. This ensures handlePopRoute() fires when the user
    // presses back, which triggers didPopRoute() in app.dart.
    // The onPopInvokedWithResult is a belt-and-suspenders fallback.
    return PopScope(
      canPop: currentIndex == 0 && !isSelectionMode,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (isSelectionMode) {
          ref.read(transactionSelectionProvider.notifier).clear();
          return;
        }
        if (currentIndex != 0) {
          _onTabTapped(0);
          return;
        }
      },
      child: content,
    );
  }
}

/// Shows / hides the classic-layout FAB: scale 0.6 <-> 1 on springDefault plus
/// a fx.fast fade (springSubtle at Subtle; Off only fades).
class _FabVisibility extends StatelessWidget {
  const _FabVisibility({required this.hidden, required this.child});
  final bool hidden;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final level = KuberMotion.levelOf(context);
    final curve = KuberMotion.spatialCurve(level, KuberMotion.defaultCurve);
    return AnimatedOpacity(
      opacity: hidden ? 0 : 1,
      duration: KuberMotion.fxFast,
      child: IgnorePointer(
        ignoring: hidden,
        child: AnimatedScale(
          scale: hidden && level != MotionLevel.off ? 0.6 : 1,
          duration: level == MotionLevel.off ? Duration.zero : curve.settle,
          curve: curve,
          child: child,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Modern Floating Nav Bar
// ---------------------------------------------------------------------------

class _ModernNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onTabLongPress;
  final VoidCallback onAddTapped;
  final VoidCallback onAddLongPress;
  final bool isSelectionMode;
  final bool isKeyboardOpen;

  const _ModernNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.onTabLongPress,
    required this.onAddTapped,
    required this.onAddLongPress,
    required this.isSelectionMode,
    required this.isKeyboardOpen,
  });

  @override
  State<_ModernNavBar> createState() => _ModernNavBarState();
}

class _ModernNavBarState extends State<_ModernNavBar> {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hide = widget.isSelectionMode || widget.isKeyboardOpen;
    final inset = MediaQuery.of(context).padding.bottom;
    final bottom = inset > 22 ? inset : 22.0;

    // Perch NavShell hide: translate down 72 and fade over 160 ms; the same
    // two Kuber triggers as before (selection mode, keyboard).
    return TweenAnimationBuilder<double>(
      tween: Tween(end: hide ? 1.0 : 0.0),
      duration: KuberMotion.of(context, KuberMotion.navHide),
      curve: KuberMotion.decelerate,
      builder: (context, t, child) => Opacity(
        opacity: 1 - t,
        child: Transform.translate(
          offset: Offset(0, KuberMotion.reduced(context) ? 0 : 72 * t),
          child: IgnorePointer(ignoring: t > 0.5, child: child),
        ),
      ),
      child: SizedBox(
        height: bottom + 56 + 32,
        child: Stack(
          children: [
            // Static scrim so scrolled content fades out under the pill. Pure
            // gradient paint, no blur.
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        cs.surface.withValues(alpha: 0),
                        cs.surface.withValues(alpha: 0.92),
                        cs.surface,
                      ],
                      stops: const [0.0, 0.55, 1.0],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: KuberSpace.lg,
              right: KuberSpace.lg,
              bottom: bottom,
              // Default look whenever it fits; on a narrow screen or with a
              // large OS font the label goes first, and if even that is too
              // wide the row scales down instead of running off the screen.
              child: LayoutBuilder(
                builder: (context, c) {
                  const fabAndGap = 56.0 + 10;
                  // Only the selected tab carries a label, so measure that
                  // one; up to 6 % over is absorbed by the scale-down below
                  // (a 360 dp phone needs ~4 dp more for "Analytics").
                  final labels = KuberNavPill.widthFor(context,
                              withLabel: true, selected: widget.currentIndex) +
                          fabAndGap <=
                      c.maxWidth * 1.06;
                  return Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10,
                        children: [
                          KuberNavPill(
                            index: widget.currentIndex,
                            onSelect: widget.onTap,
                            onLongPress: widget.onTabLongPress,
                            showLabels: labels,
                          ),
                          KuberNavFab(
                            onTap: widget.onAddTapped,
                            onLongPress: widget.onAddLongPress,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KuberAnimatedNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onTabLongPress;

  const _KuberAnimatedNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.onTabLongPress,
  });

  @override
  State<_KuberAnimatedNavBar> createState() => _KuberAnimatedNavBarState();
}

class _KuberAnimatedNavBarState extends State<_KuberAnimatedNavBar> {
  static const _animDuration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    return ColoredBox(
      color: cs.surfaceContainer,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 80,
          child: Row(
            children: List.generate(kuberNavItems.length, (i) {
              final item = kuberNavItems[i];
              final isSelected = i == widget.currentIndex;
              return Expanded(
                child: _NavBarItem(
                  item: item,
                  isSelected: isSelected,
                  animDuration: _animDuration,
                  onTap: () => widget.onTap(i),
                  onLongPress: widget.onTabLongPress,
                  cs: cs,
                  tt: tt,
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatefulWidget {
  final KuberNavItem item;
  final bool isSelected;
  final Duration animDuration;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final ColorScheme cs;
  final TextTheme tt;

  const _NavBarItem({
    required this.item,
    required this.isSelected,
    required this.animDuration,
    required this.onTap,
    this.onLongPress,
    required this.cs,
    required this.tt,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animDuration,
      value: widget.isSelected ? 1.0 : 0.0,
    );
    _scaleAnim = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void didUpdateWidget(_NavBarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected != oldWidget.isSelected) {
      if (widget.isSelected) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return KuberInkWell(
      material: true,
      borderRadius: KuberShape.largeR,
      onTap: () {
        if (!widget.isSelected) KuberHaptics.tick();
        widget.onTap();
      },
      onLongPress: widget.onLongPress,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          final cs = widget.cs;
          final iconColor = Color.lerp(
            cs.onSurfaceVariant,
            cs.onSecondaryContainer,
            t,
          )!;
          final index = kuberNavItems.indexOf(widget.item);
          final labelStr = localNavLabel(context, widget.item.label);

          // Classic: M3 NavigationBar item (64x32 stadium indicator in
          // secondaryContainer, labelMedium below). Same controller as before.
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnim,
                child: Container(
                  width: 64,
                  height: 32,
                  decoration: BoxDecoration(
                    color: cs.secondaryContainer.withValues(alpha: t),
                    borderRadius: KuberShape.fullR,
                  ),
                  alignment: Alignment.center,
                  child: KuberNavGlyph(index: index, color: iconColor),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: widget.animDuration,
                style: widget.tt.labelMedium!.copyWith(
                  color: widget.isSelected ? cs.onSurface : cs.onSurfaceVariant,
                ),
                child: Text(
                  labelStr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
