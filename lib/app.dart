import 'core/services/shortcut_pin_service.dart' show appDrawerEntriesProvider;
import 'features/backups/providers/backup_provider.dart' show backupSettingsProvider;
import 'features/kuber_cards/providers/kuber_cards_provider.dart' show cardVaultMetaProvider;
import 'features/settings/screens/settings_pages.dart' show notificationsAllowedProvider;
import 'dart:async';

import 'package:flutter/material.dart';
import 'features/charts/providers/home_income_expense_provider.dart';
import 'features/pro/trial/widgets/trial_ended_sheet.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show FlutterQuillLocalizations;

import 'features/rate/rate_prompt.dart' show rateBootProvider, recordRateLaunch;
import 'main.dart' show onOpenBatchReadyProvider;
import 'features/settings/providers/theme_options_provider.dart';
import 'features/kuber_cards/providers/kuber_cards_provider.dart';
import 'core/database/isar_service.dart';
import 'package:go_router/go_router.dart';
import 'core/background/background_reporter.dart';
import 'core/background/background_run_controller.dart';
import 'core/background/background_tasks.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'core/motion/motion.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'core/utils/ui_idle.dart';
import 'core/utils/locale_font.dart' show AppLocale;
import 'core/router/app_router.dart';
import 'core/services/notification_service.dart';
import 'core/services/shake_service.dart';
import 'features/accounts/data/credit_card_reminder_service.dart';
import 'core/services/widget_sync_service.dart';
import 'core/theme/app_theme.dart';
import 'features/analytics/providers/analytics_provider.dart';
import 'features/auth/screens/lock_screen.dart';
import 'features/budgets/services/budget_service.dart';
import 'features/history/providers/history_filter_provider.dart';
import 'features/history/providers/history_view_provider.dart';
import 'features/history/providers/selection_provider.dart';
import 'features/transactions/providers/transaction_provider.dart';
import 'features/ledger/data/ledger_reminder_processor.dart';
import 'features/notifications/data/notification_repository.dart';
import 'features/notifications/providers/notification_provider.dart';
import 'features/notifications/utils/deep_link_handler.dart';
import 'features/pro/debug/entitlement_override.dart';
import 'shared/widgets/kuber_extended_fab.dart';
import 'features/home_v2/providers/home_v2_provider.dart';
import 'features/pro/paywall/billing_ui_state.dart';
import 'features/pro/paywall/pro_state.dart';
import 'features/pro/services/promo_config_service.dart';
import 'features/pro/services/purchase_service.dart';
import 'features/pro/trial/trial_state.dart';
import 'features/reminders/data/reminders_repository.dart';
import 'features/settings/providers/settings_provider.dart';
import 'features/sms_import/providers/sms_import_provider.dart';
import 'features/tutorial/widgets/tutorial_overlay.dart';
import 'shared/widgets/app_scaffold.dart';

class KuberApp extends ConsumerStatefulWidget {
  const KuberApp({super.key});

  @override
  ConsumerState<KuberApp> createState() => _KuberAppState();
}

class _KuberAppState extends ConsumerState<KuberApp>
    with WidgetsBindingObserver {
  // Stable cached instances of theme to prevent tab-switch rebuild animations/jank,
  // refreshed only when the active Locale or theme family changes. This is the
  // app's single theme cache; both dimensions must key it (see
  // specs/plans/theme-personalization-cache-audit.md).
  Locale? _cachedLocale;
  ThemeVariant? _cachedVariant;
  bool? _cachedExpressive;
  bool? _cachedPureBlack;
  Color? _cachedSeed;
  ThemeData? _lightTheme;
  ThemeData? _darkTheme;

  /// The brand splash is native (flutter_native_splash, as in PostPurush) and
  /// goes away on the first frame. The on-open batch still waits this long
  /// after it, the length of the old in-app splash (400 + 900 + 320 ms), so
  /// Home's first frames keep the UI isolate to themselves
  /// (specs/performance.md startup order).
  static const _onOpenSettleDelay = Duration(milliseconds: 1620);

  StreamSubscription<String>? _notificationTapSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // System notification tapped while the app was running: same routing map
    // as the in-app sheet.
    _notificationTapSub = notificationTaps.stream
        .listen((payload) => handleNotificationTap(ref, payload: payload));
    // One reporter for background work (D3): any started run is followed,
    // and View opens History filtered to what a job added.
    BackgroundTasks.onStarted =
        (since) => ref.read(backgroundRunWatchProvider.notifier).watchFrom(since);
    BackgroundReporter.instance.openAdded = (ids) {
      ref.read(historyFilterProvider.notifier).showOnly(ids.toSet());
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null) GoRouter.of(ctx).go('/history');
    };
    // On-open processing deferred to after the first frame so it never delays
    // cold start. Uses ProviderScope's overrides (Isar etc), so it must run
    // after the scope is in place.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Rate sheet: the cold-start count is written once, after the first frame.
      recordRateLaunch(ref.read(rateBootProvider).launch);
      Future.delayed(_onOpenSettleDelay, _onSplashFinished);
    });
  }

  bool _splashFinished = false;
  bool _onOpenBatchRan = false;

  /// Runs the on-open batch once, and only after the cold-start splash has
  /// fully faded. Anything earlier competes with Home's first frames.
  void _maybeRunOnOpenBatch() {
    if (_onOpenBatchRan || !_splashFinished) return;
    _onOpenBatchRan = true;
    // Publish "interactive" for other on-app-open work (Home SMS scan etc).
    ref.read(onOpenBatchReadyProvider.notifier).state = true;
    _runOnOpenBatch();
  }

  void _onSplashFinished() {
    if (!mounted) return;
    _splashFinished = true;
    _maybeRunOnOpenBatch();
  }

  /// The on-open maintenance batch. Best-effort; each item is individually
  /// guarded. Runs once per cold start, after the splash has finished (see
  /// _maybeRunOnOpenBatch).
  void _runOnOpenBatch() {
    _runBudgetMaintenance();
    _checkMotionDevice();
    _runOnOpenLedgerReminders();
    _startBackgroundTasks('coldStart');
    _runSmsCleanup();
    _runReminderMaintenance();
    _runCreditCardReminderMaintenance();
    _runWidgetSync();
    _runTrialMaintenance();
    _initPurchases();
    _initPromoConfig();
    // Warm the non-Home tabs' providers ~1.5s later — late enough that Home's
    // reveal and the batch above have settled, early enough that a user tapping
    // Analytics or History hits cached data. Must never overlap the splash
    // fade-out: the warm-up blocks the UI isolate ~25 ms on a 6k-row ledger.
    Future.delayed(const Duration(milliseconds: 1500), _warmTabProviders);
  }

  /// Motion level, Auto: classifies the phone once (RAM, low-RAM flag) and
  /// caches it, so later cold starts read it with the other prefs. Off the
  /// startup path: runs from the on-open batch only.
  void _checkMotionDevice() {
    ref.read(motionDeviceProvider.notifier).check(() async {
      if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return null;
      final info = await DeviceInfoPlugin().androidInfo;
      return (info.physicalRamSize, info.isLowRamDevice);
    });
  }

  /// Warms the providers that the Analytics and History tabs consume on first
  /// build, so tapping either tab doesn't trigger an O(N) synchronous compute
  /// in the middle of the tab-switch animation. Deliberately delayed (not
  /// run immediately post-frame) so Home's own first-paint hydration is not
  /// competing with this warm-up for the UI thread.
  void _warmTabProviders() {
    if (!mounted) return;
    try {
      ref.read(analyticsFilterProvider);
      ref.read(analyticsTransactionsProvider);
      ref.read(analyticsComputedProvider);
      // Home's Income & expense months (one pass over the ledger), so the
      // card's first build below the fold doesn't pay for it.
      ref.read(monthlyChartPeriodsProvider);
      ref.read(historyViewProvider.future).ignore();
      ref.read(transferPairAccountIdsProvider.future).ignore();
      // Settings' subtitles, so opening it runs no reads of its own.
      ref.read(appDrawerEntriesProvider.future).ignore();
      ref.read(backupSettingsProvider.future).ignore();
      ref.read(cardVaultMetaProvider.future).ignore();
      ref.read(appVersionProvider.future).ignore();
      ref.read(notificationsAllowedProvider.future).ignore();
    } catch (e, stack) {
      debugPrint('Kuber: tab provider warm-up failed (non-fatal): $e\n$stack');
    }
  }

  /// v7.0.0-b trial: reconciles row, Block Store and clock guard, reschedules
  /// the reminders. Best-effort; never affects launch.
  Future<void> _runTrialMaintenance() async {
    try {
      await ref.read(proTrialProvider.notifier).reconcile();
      final info = ref.read(proTrialProvider);
      // Once, on the first open after the end, for users who are not Pro.
      if (info.isEnded && info.startAt != null && !info.endedNoticeShown &&
          !ref.read(kuberProStateProvider).isPro) {
        final ctx = rootNavigatorKey.currentContext;
        if (ctx != null && ctx.mounted) {
          await ref.read(proTrialProvider.notifier).markEndedNoticeShown();
          if (ctx.mounted) await showTrialEndedSheet(ctx);
        }
      }
    } catch (e, stack) {
      debugPrint('Kuber: trial maintenance failed (non-fatal): $e\n$stack');
    }
  }

  /// Connects to Google Play Billing and reconciles entitlement on cold start.
  /// Deferred to after first frame and fully guarded — a device with no Play
  /// services, or any billing error, must never affect launch. Once connected,
  /// PurchaseService listens to the purchase stream for the app's lifetime.
  Future<void> _initPurchases() async {
    try {
      // Offline-fallback prices for the paywall, before the live query lands.
      await ref.read(cachedProductPricesProvider.notifier).hydrate();
      // DEBUG-ONLY: load any forced entitlement override before the first
      // entitlement read so the notifier hydrates from it. No-op in release.
      if (kEntitlementOverrideEnabled) {
        await DebugEntitlementOverride.hydrate();
        // Something may already have read the entitlement before the
        // persisted override loaded; re-derive so it survives restarts.
        if (DebugEntitlementOverride.state != null) {
          ref.invalidate(kuberProStateProvider);
        }
      }
      // The entitlement row was created in main()'s bootstrap; force a read so
      // the notifier hydrates from Isar (synchronous), then clear the
      // Pro-bootstrap gate that keeps the Settings card skeleton and the
      // hidden trial pill in their loading state.
      final proState = ref.read(kuberProStateProvider);
      ref.read(proBootstrapLoadingProvider.notifier).state = false;

      // PRO-GATE: heal a free user still persisted on a Pro accent family
      // (selected before gating was re-enabled). One-shot; the runtime listener
      // in build() covers later drops.
      if (!proState.hasProAccess) {
        await ref.read(settingsProvider.future);
        await ref
            .read(settingsProvider.notifier)
            .reconcileThemeEntitlement(hasProAccess: false);
      }

      await ref.read(purchaseServiceProvider).initialize();
    } catch (e, stack) {
      debugPrint('Kuber: purchase init failed (non-fatal): $e\n$stack');
      // Never strand the UI on skeletons if billing init throws.
      ref.read(proBootstrapLoadingProvider.notifier).state = false;
    }
  }

  /// Refreshes the remote promo campaign (best-effort, TTL-gated) and hydrates
  /// the in-memory config so promo surfaces can read it synchronously. Fully
  /// guarded — a promo is a nice-to-have and must never affect launch.
  Future<void> _initPromoConfig() async {
    try {
      await const PromoConfigService().refreshIfStale();
      await ref.read(promoConfigProvider.notifier).hydrate();
    } catch (e, stack) {
      debugPrint('Kuber: promo config init failed (non-fatal): $e\n$stack');
    }
  }

  /// Refreshes all native home-screen widgets. Best-effort and post-first-frame
  /// so it never delays cold start; internally isolated so it can't crash the app.
  Future<void> _runWidgetSync() async {
    try {
      await ref.read(widgetSyncServiceProvider).syncAll();
    } catch (e, stack) {
      debugPrint('Kuber: widget sync failed (non-fatal): $e\n$stack');
    }
  }

  // Date (y/m/d) of the last scheduled-backup check, so resume doesn't re-check
  // on every foreground. The shortest backup interval is 1 day, so checking at
  // most once per calendar day is sufficient and cheap.
  DateTime? _lastBackgroundCheckDay;

  // Date (y/m/d) of the last credit-card billing re-arm. Bill/due dates change
  // at most daily, and the account save path re-arms immediately on any edit,
  // so this on-open healing pass only needs to run once per calendar day —
  // keeping frequent resumes from repeating the notification plugin calls.
  DateTime? _lastCreditReminderMaintenanceDay;

  // Timestamp of the last on-resume Play Billing reconcile. Pro users: once per
  // 15 minutes (lapse / renewal are day-scale). Free users: not at all on a
  // normal resume (the cold-start reconcile covers an app reopen); only for
  // 30 minutes after they tap Restore / Redeem, throttled to 30s, since they
  // may be redeeming in the Play Store and switching back.
  DateTime? _lastEntitlementReconcile;

  /// Asks Play Billing to re-report purchases on resume so entitlement reflects
  /// a lapse / renewal / promo redemption that happened while backgrounded — and
  /// so a purchase Play couldn't yet see on cold start (a cold local cache on a
  /// fresh install) is caught the next time the user returns. Silent (a restored
  /// purchase never pops a sheet), throttled (see [_lastEntitlementReconcile]), and fully
  /// guarded — billing is never allowed to affect the foreground path.
  ///
  /// A per-session cap was deliberately NOT added: a returning owner whose
  /// entitlement hasn't synced yet is exactly who needs another background look,
  /// and the throttle already bounds the work.
  Future<void> _reconcileEntitlementOnResume() async {
    // Lifetime never expires and, once known, never needs re-checking.
    if (ref.read(kuberProStateProvider).plan == ProPlan.lifetime) return;

    final isPro = ref.read(kuberProStateProvider).isPro;
    if (!isPro && !ref.read(purchaseServiceProvider).isWatchingForPurchase) {
      return;
    }
    final now = DateTime.now();
    final last = _lastEntitlementReconcile;
    final throttle =
        isPro ? const Duration(minutes: 15) : const Duration(seconds: 30);
    if (last != null && now.difference(last) < throttle) return;
    _lastEntitlementReconcile = now;

    try {
      final service = ref.read(purchaseServiceProvider);
      // Play may have come up since launch (the user signed in to the Play
      // Store to redeem a code); connect now instead of needing a restart.
      if (!await service.ensureAvailable()) return;
      await service.restorePurchases(source: 'resume');
      // A subscription that ended (e.g. a free promo month never paid for)
      // is dropped only after two confirmed-empty checks; see checkForLapse.
      await service.checkForLapse(source: 'resume');
    } catch (e, stack) {
      debugPrint('Kuber: on-resume entitlement reconcile failed: $e\n$stack');
    }
  }

  /// Budget period roll-over (was run by the old recurring loader on
  /// first-of-day starts) and the alert check.
  Future<void> _runBudgetMaintenance() async {
    try {
      final budgets = ref.read(budgetServiceProvider);
      await budgets.init();
      await budgets.checkAllOnAppOpen();
    } catch (e, stack) {
      debugPrint('Kuber: budget maintenance failed (non-fatal): $e\n$stack');
    }
  }

  /// Starts the launch task queue (due recurring / EMIs / SIPs, maturity
  /// checks, automatic backup) in the background. Cold start, and the first
  /// resume of each new day (Android keeps the process warm, so a cold start
  /// alone could skip days). Nothing starts when nothing is due.
  Future<void> _startBackgroundTasks(String trigger) async {
    final now = DateTime.now();
    _lastBackgroundCheckDay = DateTime(now.year, now.month, now.day);
    try {
      // The worker's engine starts on the main thread (~35 ms): not while
      // Home is still animating.
      await whenUiIdle();
      if (!mounted) return;
      final started = await BackgroundTasks.start(
          ref.read(isarProvider), lookupAppLocalizations(AppLocale.current),
          trigger: trigger);
      // A started run is followed through BackgroundTasks.onStarted.
      debugPrint('Kuber: background tasks ($trigger): ${started ? 'started' : 'nothing due'}');
    } catch (e, stack) {
      debugPrint('Kuber: background tasks failed to start (non-fatal): $e\n$stack');
    }
  }

  DateTime? _backgroundedAt;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    // Kuber Cards auto-lock: mark the background time on pause/hide, and re-lock
    // on resume if we were away longer than the 60s threshold.
    final cardsSession = ref.read(cardSessionProvider.notifier);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      cardsSession.noteBackgrounded();
    } else if (state == AppLifecycleState.resumed) {
      cardsSession.relockIfExpired();
    }
    // Home v2 sessions: a return after 30+ minutes in the background starts
    // a new Home session (suggestion-rules.md Definitions).
    if (state == AppLifecycleState.paused) {
      _backgroundedAt ??= DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      final since = _backgroundedAt;
      _backgroundedAt = null;
      if (since != null &&
          DateTime.now().difference(since) >= const Duration(minutes: 30)) {
        ref.read(homeSessionProvider.notifier).state++;
      }
    }
    // When leaving the app (e.g. pressing Home), push the latest data to the
    // home-screen widgets so they reflect any change made this session before
    // the user looks at them.
    if (state == AppLifecycleState.paused) {
      _runWidgetSync();
      return;
    }
    if (state != AppLifecycleState.resumed) return;
    // A reminder notification may have fired while we were backgrounded —
    // mirror any newly-due reminders into the in-app inbox and heal alarms.
    _runReminderMaintenance();
    _runCreditCardReminderMaintenance();
    // The trial may have ended while backgrounded (or the clock moved).
    ref.read(proTrialProvider.notifier).evaluate().ignore();
    // Refresh home-screen widgets so a change made this session (then a jump to
    // the launcher) reflects within seconds of returning.
    _runWidgetSync();
    // The user may have granted SMS permission via system settings while we
    // were backgrounded — invalidate the lightweight home-tab provider so
    // the SMS card picks up the new permission on the next frame.
    ref.invalidate(smsHomeInfoProvider);
    // Reconcile Pro entitlement with Play Billing on resume: a subscription may
    // have lapsed, renewed, or a promo code been redeemed in Play while we were
    // backgrounded. Silent + throttled + best-effort.
    _reconcileEntitlementOnResume();
    // Already started today? Occurrences are daily at most, and a daily (or
    // longer) backup can't be due again, so skip: no DB read per foreground.
    final now = DateTime.now();
    final last = _lastBackgroundCheckDay;
    if (last != null &&
        last.year == now.year &&
        last.month == now.month &&
        last.day == now.day) {
      return;
    }
    _startBackgroundTasks('resume');
  }

  /// Prunes reviewed (imported / dismissed) SMS staging rows older than 90
  /// days. Unreviewed rows are kept regardless of age. Best-effort and
  /// post-first-frame so it never blocks the home render.
  Future<void> _runSmsCleanup() async {
    try {
      final cutoff = DateTime.now().subtract(const Duration(days: 90));
      await ref.read(smsImportRepositoryProvider).cleanupOlderThan(cutoff);
    } catch (e, stack) {
      debugPrint('Kuber: on-open SMS cleanup failed (non-fatal): $e\n$stack');
    }
  }

  /// On-open ledger reminder pass (in-app records + dedupe-gated OS
  /// notifications). Best-effort and post-first-frame — a failure here must
  /// never affect launch or block the UI.
  Future<void> _runOnOpenLedgerReminders() async {
    try {
      final isar = ref.read(isarProvider);
      await LedgerReminderProcessor(
        isar: isar,
        notificationRepo: NotificationRepository(isar),
        showOs: NotificationService().showAppNotification,
      ).checkAll();
    } catch (e, stack) {
      debugPrint('Kuber: on-open ledger reminders failed (non-fatal): $e\n$stack');
    }
  }

  /// On-open reminder pass: 7-day completed cleanup, inbox mirroring of due
  /// reminders, and re-registering upcoming notification alarms. Best-effort
  /// and post-first-frame so it never delays cold start.
  Future<void> _runReminderMaintenance() async {
    try {
      final isar = ref.read(isarProvider);
      await RemindersRepository(isar).onAppOpenMaintenance();
    } catch (e, stack) {
      debugPrint(
          'Kuber: on-open reminder maintenance failed (non-fatal): $e\n$stack');
    }
  }

  /// On-open credit-card billing pass: re-arm the next bill/due reminder for
  /// every credit card (advances to next month after one fires, heals reboots).
  /// Gated to at most once per calendar day (cold start always runs since the
  /// field resets with the process); best-effort and post-first-frame.
  Future<void> _runCreditCardReminderMaintenance() async {
    final now = DateTime.now();
    final last = _lastCreditReminderMaintenanceDay;
    if (last != null &&
        last.year == now.year &&
        last.month == now.month &&
        last.day == now.day) {
      return;
    }
    _lastCreditReminderMaintenanceDay = DateTime(now.year, now.month, now.day);
    try {
      final isar = ref.read(isarProvider);
      await CreditCardReminderService(isar).onAppOpenMaintenance();
    } catch (e, stack) {
      debugPrint(
          'Kuber: on-open credit-card reminder maintenance failed (non-fatal): $e\n$stack');
    }
  }

  @override
  void dispose() {
    _notificationTapSub?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Central back-button handler. Cascades through navigators, then custom
  /// app-level actions (selection clear, tab switching, exit).
  @override
  Future<bool> didPopRoute() async {
    // 1. Pop from root navigator (bottom sheets, full-screen sub-pages).
    if (await _maybePop(rootNavigatorKey.currentState)) return true;

    // 1b. The Welcome flow is one route with its own pages: let its
    // PopScope step back a page (it only lets go on the Welcome page).
    final location = ref
        .read(routerProvider)
        .routerDelegate
        .currentConfiguration
        .uri
        .path;
    if (location.startsWith('/onboarding') &&
        (await rootNavigatorKey.currentState?.maybePop() ?? false)) {
      return true;
    }

    // 2. Pop from the active shell branch navigator. Asked even when it
    // has only the tab's root page, so a PopScope on that page (History's
    // open search) gets the back first; an unblocked root page bubbles.
    final currentIndex = ref.read(currentShellTabIndexProvider);
    if (currentIndex >= 0 && currentIndex < shellNavigatorKeys.length) {
      if (await shellNavigatorKeys[currentIndex].currentState?.maybePop() ??
          false) {
        return true;
      }
    }

    // 3. Clear selection mode (typically on the History tab).
    if (ref.read(isSelectionModeProvider)) {
      ref.read(transactionSelectionProvider.notifier).clear();
      return true;
    }

    // 4. Non-Home tab: switch to Home.
    if (currentIndex != 0) {
      ref.read(routerProvider).go('/');
      ref.read(currentShellTabIndexProvider.notifier).state = 0;
      return true;
    }

    // 5. Home tab with nothing to pop: exit the app.
    await SystemNavigator.pop();
    return true;
  }

  Future<bool> _maybePop(NavigatorState? navigator) async {
    if (navigator == null || !navigator.canPop()) return false;
    return navigator.maybePop();
  }

  /// Intercepts NavigationNotification from the Router subtree and ensures
  /// setFrameworkHandlesBack(true) is called when we need custom back
  /// handling (non-Home tab or selection mode active).
  ///
  /// On Android 13+ (API 33+), the OS only routes back events to Flutter
  /// when setFrameworkHandlesBack(true) has been called. The Router's own
  /// NavigationNotification may not always propagate correctly to the
  /// framework's _WidgetsAppState (which is responsible for this call)
  /// when only a PopScope changes without an actual route push/pop.
  ///
  /// By intercepting the notification here and calling
  /// setFrameworkHandlesBack ourselves, we ensure the platform always
  /// knows Flutter handles back when needed.
  bool _handleNavigationNotification(NavigationNotification notification) {
    final idx = ref.read(currentShellTabIndexProvider);
    final sel = ref.read(isSelectionModeProvider);
    // We handle back if: the child navigator reports it can handle pop,
    // OR we have custom handling (non-Home tab, selection mode).
    final shouldHandle = notification.canHandlePop || idx != 0 || sel;
    SystemNavigator.setFrameworkHandlesBack(shouldHandle);
    // Stop propagation — we've already called setFrameworkHandlesBack,
    // so _WidgetsAppState doesn't need to (and can't override us).
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final themeVariant = ref.watch(themeVariantProvider);
    final router = ref.watch(routerProvider);
    // Shake to add (Android, off by default): idle until the on-open batch.
    ref.watch(shakeServiceProvider);
    final locale = ref.watch(localeProvider);

    final themeOptions = ref.watch(themeOptionsProvider);
    // Wallpaper colour is a Pro theme like the non-Signature families.
    final seed = themeOptions.dynamicColor &&
            ref.watch(kuberProStateProvider.select((s) => s.hasProAccess))
        ? ref.watch(wallpaperSeedProvider).valueOrNull
        : null;

    if (_cachedLocale != locale ||
        _cachedVariant != themeVariant ||
        _cachedExpressive != themeOptions.expressive ||
        _cachedPureBlack != themeOptions.pureBlack ||
        _cachedSeed != seed ||
        _lightTheme == null ||
        _darkTheme == null) {
      _cachedLocale = locale;
      _cachedVariant = themeVariant;
      _cachedExpressive = themeOptions.expressive;
      _cachedPureBlack = themeOptions.pureBlack;
      _cachedSeed = seed;
      _lightTheme = AppTheme.light(locale, themeVariant, seed, themeOptions.expressive);
      _darkTheme = AppTheme.dark(
          locale, themeVariant, themeOptions.pureBlack, seed, themeOptions.expressive);
    }

    // PRO-GATE: when Pro access drops mid-session (trial end, debug Force-Free),
    // revert a Pro accent family back to free Kuber Signature. The cold-start
    // case (a lapsed user still persisted on a Pro theme) is healed once in
    // `_initPurchases`, since a listener without an immediate fire won't see a
    // state that was already free on first build.
    ref.listen<bool>(
      kuberProStateProvider.select((s) => s.hasProAccess),
      (prev, next) {
        if (!next) {
          ref
              .read(settingsProvider.notifier)
              .reconcileThemeEntitlement(hasProAccess: next);
        }
      },
    );

    // Watch these so the widget rebuilds (and the notification listener
    // re-evaluates) when tab or selection state changes.
    ref.watch(currentShellTabIndexProvider);
    ref.watch(isSelectionModeProvider);

    return MaterialApp.router(
      title: 'Kuber',
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: themeMode,
      // The theme-change ripple (ThemeRipple, below) reveals the new theme;
      // no cross-fade underneath it.
      themeAnimationDuration: Duration.zero,
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        // Before the stock Material delegate so English picks it up.
        _IndianEnglishMaterialLocalizations(),
        ...AppLocalizations.localizationsDelegates,
        // Required by the flutter_quill editor used in Kuber Notes.
        FlutterQuillLocalizations.delegate,
      ],
      builder: (context, child) {
        final brightness = Theme.of(context).brightness;
        final isDark = brightness == Brightness.dark;

        // NotificationListener intercepts NavigationNotification from the
        // Router (child) and calls setFrameworkHandlesBack() directly.
        // This sits between the Router and _WidgetsAppState, ensuring
        // we control when the platform registers Flutter's back callback.
        return MotionScopeHost(
          child: ThemeRipple(
          // Haptics stay quiet while any list scrolls or flings.
          child: NotificationListener<ScrollNotification>(
          onNotification: _trackScrollForHaptics,
          child: NotificationListener<NavigationNotification>(
          onNotification: _handleNavigationNotification,
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            // Edge-to-edge: set only icon brightness (applied via the modern
            // WindowInsetsController path). Do NOT set bar colors — those route
            // through the deprecated Window.setStatusBarColor /
            // setNavigationBarColor APIs and are no-ops on Android 15. The bars
            // are transparent for free in edge-to-edge mode.
            value: SystemUiOverlayStyle(
              statusBarIconBrightness:
                  isDark ? Brightness.light : Brightness.dark,
              statusBarBrightness:
                  isDark ? Brightness.dark : Brightness.light,
              systemNavigationBarIconBrightness:
                  isDark ? Brightness.light : Brightness.dark,
            ),
            child: ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: _AppTextScale(
                child: TutorialOverlay(
                  child: SafeArea(
                    bottom: false,
                    left: false,
                    right: false,
                    // Drives the extended FAB's hide-on-scroll everywhere.
                    child: KuberFabScrollWatcher(
                      child: LockScreen(child: child!),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        ),
        ),
        );
      },
    );
  }

  static bool _trackScrollForHaptics(ScrollNotification n) {
    if (n is ScrollStartNotification || n is ScrollUpdateNotification) {
      KuberHaptics.scrolling = true;
    } else if (n is ScrollEndNotification) {
      KuberHaptics.scrolling = false;
    }
    return false;
  }
}

/// Applies the Text size setting on top of the system text scale. Its own
/// widget so the app builder above it does not depend on MediaQuery (it
/// would otherwise rebuild on every keyboard-animation frame); [child] is
/// passed through untouched.
class _AppTextScale extends ConsumerWidget {
  final Widget child;
  const _AppTextScale({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textScale = ref.watch(textScaleProvider);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(
          MediaQuery.textScalerOf(context).scale(1) * textScale,
        ),
      ),
      child: child,
    );
  }
}

/// English Material strings from en_IN instead of en_US: the same words, but
/// date pickers read and type dates as DD/MM/YYYY. Only Material widgets see
/// this; the app's locale stays `en`.
class _IndianEnglishMaterialLocalizations
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _IndianEnglishMaterialLocalizations();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(const Locale('en', 'IN'));

  @override
  bool shouldReload(_IndianEnglishMaterialLocalizations old) => false;
}
