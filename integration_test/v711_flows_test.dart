// ignore_for_file: depend_on_referenced_packages
// Kuber 7.1.1 device flows (specs/v7.1.1). One testWidgets per flow, each
// independent (it restores the plan / motion / theme / shake setting it
// changes). Screenshots: each state prints `KUBER_SHOT <name>_<variant>` and the
// host script saves `adb exec-out screencap` into specs/v7.1.1/screenshots/device/
// (same pattern as v71_shots_test.dart; no flutter drive driver needed).
//   flutter test integration_test/v711_flows_test.dart -d <id> --no-uninstall
//   one flow:  --plain-name "v7.1.1 pro"
//   variants:  --dart-define=SHOT_VARIANTS=light,dark   --dart-define=SHOT_TAG=x
// Debug build on an emulator that may be changed (demo data). Not Kuber_QA.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/motion/kuber_haptics.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/services/shake_service.dart';
import 'package:kuber/core/theme/theme_families.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/accounts/screens/accounts_screen.dart';
import 'package:kuber/features/advanced_analytics/screens/advanced_analytics_landing.dart';
import 'package:kuber/features/advanced_history/data/saved_filter.dart';
import 'package:kuber/features/advanced_history/models/ah_view.dart';
import 'package:kuber/features/advanced_history/providers/ah_providers.dart';
import 'package:kuber/features/advanced_history/screens/advanced_history_screen.dart';
import 'package:kuber/features/history/providers/history_filter_provider.dart';
import 'package:kuber/features/more/screens/about_screen.dart';
import 'package:kuber/features/more/screens/charts_screen.dart';
import 'package:kuber/features/onboarding/screens/onboarding_flow.dart';
import 'package:kuber/features/pro/debug/entitlement_override.dart';
import 'package:kuber/features/pro/paywall/pro_feature.dart';
import 'package:kuber/features/pro/paywall/pro_feature_sheet.dart';
import 'package:kuber/features/pro/paywall/pro_page_extras.dart' show kProComparisonRows;
import 'package:kuber/features/pro/paywall/pro_state.dart';
import 'package:kuber/features/pro/trial/trial_state.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/sms_import/screens/sms_import_screen.dart';
import 'package:kuber/features/tools/saved/data/saved_calculation.dart';
import 'package:kuber/features/tools/saved/providers/saved_calculations_provider.dart';
import 'package:kuber/features/widget_editor/models/home_widget_config.dart';
import 'package:kuber/features/widget_editor/providers/widget_editor_provider.dart';
import 'package:kuber/features/upcoming_events/screens/upcoming_events_full_screen.dart';
import 'package:kuber/features/widgets_gallery/data/widget_catalog.dart';
import 'package:kuber/shared/widgets/app_button.dart';
import 'package:kuber/shared/widgets/kuber_bottom_sheet.dart';
import 'package:kuber/shared/widgets/kuber_comparison_table.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';
import 'package:kuber/shared/widgets/kuber_search_pill.dart';
import 'package:kuber/features/tutorial/models/tutorial_step_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

const _variants = String.fromEnvironment('SHOT_VARIANTS', defaultValue: 'light,dark');
const _tag = String.fromEnvironment('SHOT_TAG');

const _shake = MethodChannel('com.grs.kuber/shake');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  String variant = '';

  void shot(String name) =>
      debugPrint('KUBER_SHOT ${name}_$variant${_tag.isEmpty ? '' : '_$_tag'}');

  Future<void> shotWait(WidgetTester t, String name,
      [Duration d = const Duration(milliseconds: 1500)]) async {
    shot(name);
    await settle(t, d);
  }

  /// Boots the app past onboarding with the info sheets already seen.
  Future<ProviderContainer> start(WidgetTester t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    for (final k in [
      PrefsKeys.seenInfoAccounts,
      PrefsKeys.seenInfoLedger,
      PrefsKeys.seenInfoLoans,
      PrefsKeys.seenInfoInvestments,
    ]) {
      await prefs.setBool(k, true);
    }
    await boot(t);
    return container(t);
  }

  String location(WidgetTester t) => container(t)
      .read(routerProvider)
      .routerDelegate
      .currentConfiguration
      .last
      .matchedLocation;

  Future<void> setTheme(WidgetTester t, String v) async {
    await container(t)
        .read(settingsProvider.notifier)
        .setThemeMode(v == 'light' ? ThemeMode.light : ThemeMode.dark);
    await settle(t, const Duration(milliseconds: 800));
  }

  /// Runs [body] once per SHOT_VARIANTS theme, then restores light.
  Future<void> eachTheme(WidgetTester t, Future<void> Function() body) async {
    for (final v in _variants.split(',')) {
      variant = v;
      await setTheme(t, v);
      await body();
    }
    await setTheme(t, 'light');
  }

  Future<void> closeSheet(WidgetTester t) async {
    rootNavigatorKey.currentState!.pop();
    await settle(t);
  }

  /// Pro plans: the debug entitlement override (free, subscribed) and the debug
  /// trial grant (trial).
  Future<void> setPlan(WidgetTester t, String plan) async {
    final c = container(t);
    final trial = c.read(proTrialProvider.notifier);
    switch (plan) {
      case 'free':
        await DebugEntitlementOverride.set(DebugForcedTier.free);
        await trial.debugReset();
      case 'trial':
        await DebugEntitlementOverride.set(null);
        await trial.debugReset();
        c.invalidate(kuberProStateProvider);
        await trial.debugGrant();
      case 'subscribed':
        await DebugEntitlementOverride.set(DebugForcedTier.yearly);
      default:
        await DebugEntitlementOverride.set(null);
        await trial.debugReset();
    }
    c.invalidate(kuberProStateProvider);
    await settle(t, const Duration(milliseconds: 800));
  }

  /// Wraps a flow so the override / trial / theme / motion come back as they were.
  Future<void> restore(WidgetTester t, DebugForcedTier? plan) async {
    final c = container(t);
    await DebugEntitlementOverride.set(plan);
    await c.read(proTrialProvider.notifier).debugReset();
    c.invalidate(kuberProStateProvider);
    await c.read(motionPreferenceProvider.notifier).set(MotionPreference.auto);
    await c.read(settingsProvider.notifier).setThemeMode(ThemeMode.light);
    await settle(t, const Duration(milliseconds: 500));
  }

  /// Taps the More search icon and returns after the pill shows.
  Future<void> openMoreSearch(WidgetTester t) async {
    await go(t, '/more');
    await settle(t, const Duration(seconds: 1));
    await t.tap(find.byIcon(Icons.search_rounded).first, warnIfMissed: false);
    await pumpUntil(t, find.byType(KuberSearchPill));
    await settle(t, const Duration(milliseconds: 600));
  }

  /// enterText does not reach the field on a device: set the controller, then
  /// call the pill's onChanged as typing does (as perf_v711_test).
  Future<void> typeInPill(WidgetTester t, String s) async {
    final pill = t.widget<KuberSearchPill>(find.byType(KuberSearchPill).first);
    pill.controller.value =
        TextEditingValue(text: s, selection: TextSelection.collapsed(offset: s.length));
    pill.onChanged(s);
    await settle(t, const Duration(milliseconds: 1200));
  }

  /// First big tappable KuberInkWell under the header (a row or a card).
  Finder firstRow() {
    final all = find.byType(KuberInkWell).evaluate().toList();
    for (final e in all) {
      final r = e.renderObject;
      if (r is! RenderBox || !r.attached || !r.hasSize) continue;
      final p = r.localToGlobal(Offset.zero);
      if (p.dy > 140 && p.dy < 900 && r.size.width > 150 && r.size.height > 40) {
        return find.byElementPredicate((x) => identical(x, e));
      }
    }
    return find.byType(KuberInkWell).first;
  }

  /// The Upcoming events card is opt-in on Home: turn it on, return the old state.
  Future<bool> upcomingOnHome(WidgetTester t, bool on) async {
    final c = container(t);
    final configs = await c.read(homeWidgetsProvider.future);
    final i = configs.indexWhere((x) => x.id == 'upcoming_events_widget');
    final was = i >= 0 && configs[i].enabled;
    if (i >= 0 && was != on) {
      final next = [...configs]..[i] = configs[i].copyWith(enabled: on);
      await c.read(widgetPreferenceRepositoryProvider).save(WidgetEditorScope.home, next);
      c.invalidate(homeWidgetsProvider);
      await settle(t, const Duration(milliseconds: 800));
    }
    return was;
  }

  /// Drags the page up until [f] is built (lists build lazily; the finder can
  /// be empty until scrolled to).
  Future<void> scrollTo(WidgetTester t, Finder f, {int max = 80}) async {
    // The first Scrollable can be a horizontal strip (Home stories).
    final vertical = find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down).first;
    for (var i = 0; i < max && f.evaluate().isEmpty; i++) {
      await t.drag(vertical, const Offset(0, -300), warnIfMissed: false);
      await t.pump(const Duration(milliseconds: 150));
    }
    await pumpUntil(t, f, reason: '$f after scrolling');
  }

  // 1. Shake ---------------------------------------------------------------
  smokeTest('v7.1.1 shake: intensity row and vibration', (t) async {
    final c = await start(t);
    // Native vibrates for real; the main agent reads logcat KuberShake / dumpsys.
    final startOn = c.read(shakeToAddProvider);
    final startLevel = c.read(shakeVibrationProvider);
    try {
      await c.read(shakeToAddProvider.notifier).set(false);
      await go(t, '/more/settings/preferences');
      await pumpUntil(t, find.text(en.shakeTitle));
      expect(find.text(en.v711ShakeIntensity), findsNothing, reason: 'row hidden while off');
      await shotWait(t, 'shake_settings_off');

      await c.read(shakeToAddProvider.notifier).set(true);
      await settle(t, const Duration(milliseconds: 800));
      await pumpUntil(t, find.text(en.v711ShakeIntensity));
      await shotWait(t, 'shake_settings_on');

      final picks = {
        en.v711ShakeIntensityLight: ShakeVibration.light,
        en.v711ShakeIntensityMedium: ShakeVibration.medium,
        en.v711ShakeIntensityStrong: ShakeVibration.strong,
        en.v711ShakeIntensityOff: ShakeVibration.off,
      };
      for (final e in picks.entries) {
        await tapText(t, en.v711ShakeIntensity);
        await pumpUntil(t, find.byType(KuberBottomSheet));
        await shotWait(t, 'shake_sheet_before_${e.value.name}', const Duration(milliseconds: 600));
        // The sheet lists the four names; the row's own value text may show the
        // same word, so tap the one inside the sheet.
        final inSheet = find.descendant(of: find.byType(KuberBottomSheet), matching: find.text(e.key));
        await t.tap(inSheet.first, warnIfMissed: false);
        await settle(t, const Duration(milliseconds: 1200));
        expectNoErrors(t);
        expect(c.read(shakeVibrationProvider), e.value, reason: 'stored level ${e.value.name}');
        debugPrint('KUBER_SHAKE picked ${e.value.name}');
      }
      shot('shake_settings_after_off');

      // handleShake at Medium opens Add transaction (the real native vibrate
      // runs through the channel).
      await c.read(shakeVibrationProvider.notifier).set(ShakeVibration.medium);
      await go(t, '/');
      final p = Provider.autoDispose<void>((ref) => handleShake(ref));
      c.read(p);
      await settle(t, const Duration(seconds: 1));
      expect(location(t), '/add-transaction');
      await pumpUntil(t, find.text(en.saveExpense), reason: 'Add transaction save button');
      expect(find.text(en.saveExpense), findsOneWidget);
      await shotWait(t, 'shake_opened_add_txn', const Duration(milliseconds: 800));
      await back(t);
      // The channel exists on the Android build (no throw).
      await _shake.invokeMethod<bool>('vibrate', {'ms': 30, 'amp': 110, 'fallbackMs': 25});
      expectNoErrors(t);
    } finally {
      await c.read(shakeVibrationProvider.notifier).set(startLevel);
      await c.read(shakeToAddProvider.notifier).set(startOn);
    }
  });

  // 2. Pro feature sheets ----------------------------------------------------
  smokeTest('v7.1.1 pro: feature sheets per plan', (t) async {
    final c = await start(t);
    final startTier = DebugEntitlementOverride.tier;
    final rows = kProComparisonRows.whereType<ComparisonRow>().toList();
    expect(rows.length, ProFeatureKey.values.length);
    try {
      for (final plan in ['free', 'trial', 'subscribed']) {
        variant = plan;
        await setPlan(t, plan);
        await go(t, '/');
        await push(t, '/pro');
        await scrollTo(t, find.byType(KuberComparisonTable));
        await settle(t, const Duration(milliseconds: 800));
        shot('pro_table');
        final l = l10n(t);

        for (final row in rows) {
          final key = row.id as ProFeatureKey;
          final label = find.descendant(
              of: find.byType(KuberComparisonTable), matching: find.text(row.feature));
          await pumpUntil(t, label, reason: 'row ${row.feature}');
          await reveal(t, label.first);
          await t.pump();
          await t.tap(label.first, warnIfMissed: false);
          await pumpUntil(t, find.byType(ProFeatureSheet), reason: '${row.feature} sheet ($plan)');
          await settle(t, const Duration(milliseconds: 900));
          expect(find.descendant(of: find.byType(ProFeatureSheet), matching: find.text(key.title(l))),
              findsWidgets);
          final cta = find.text(l.v711ProTakeMeThere);
          if (key.hasDestination) {
            expect(cta, findsOneWidget, reason: '${row.feature}: Take me there');
          } else {
            expect(cta, findsNothing, reason: 'Core features has no button');
          }
          if (key == ProFeatureKey.analytics) shot('pro_sheet_${key.name}');
          expectNoErrors(t);
          await closeSheet(t);
          for (var i = 0; i < 30 && find.byType(ProFeatureSheet).evaluate().isNotEmpty; i++) {
            await t.pump(const Duration(milliseconds: 200));
          }
          expect(find.byType(ProFeatureSheet), findsNothing, reason: '${row.feature} sheet closed');
        }

        // Three representative rows: Take me there.
        Future<void> take(ProFeatureKey key) async {
          final row = rows.firstWhere((r) => r.id == key);
          final label = find.descendant(
              of: find.byType(KuberComparisonTable), matching: find.text(row.feature));
          await reveal(t, label.first);
          await t.pump();
          await t.tap(label.first, warnIfMissed: false);
          await pumpUntil(t, find.byType(ProFeatureSheet));
          await settle(t, const Duration(milliseconds: 700));
          await t.tap(find.text(l.v711ProTakeMeThere), warnIfMissed: false);
          await settle(t, const Duration(milliseconds: 1500));
        }

        await take(ProFeatureKey.sms);
        expect(location(t), '/more/sms-import', reason: 'sms destination ($plan)');
        await back(t);
        await take(ProFeatureKey.themes);
        expect(location(t), '/more/settings/theme', reason: 'themes destination ($plan)');
        await back(t);
        await take(ProFeatureKey.analytics);
        if (plan == 'free') {
          expect(location(t), '/pro', reason: 'free analytics stays (gate sheet)');
          expect(find.byType(KuberBottomSheet), findsWidgets, reason: 'analytics gate sheet');
          shot('pro_gate_analytics');
          await settle(t, const Duration(milliseconds: 800));
          await closeSheet(t);
        } else {
          expect(location(t), '/advanced-analytics', reason: 'analytics destination ($plan)');
          await back(t);
        }
        expectNoErrors(t);
        await back(t); // /pro
      }
    } finally {
      await restore(t, startTier);
      c.invalidate(kuberProStateProvider);
    }
  });

  // 3. Ripple surfaces -------------------------------------------------------
  smokeTest('v7.1.1 ripple: pressed state on pages', (t) async {
    await start(t);
    final startTier = DebugEntitlementOverride.tier;
    await setPlan(t, 'subscribed');

    Future<void> press(String name, String path, Finder screen) async {
      await go(t, path);
      await pumpUntil(t, screen, reason: name);
      await settle(t, const Duration(milliseconds: 1500));
      final target = firstRow();
      final g = await t.startGesture(t.getCenter(target));
      await t.pump(const Duration(milliseconds: 150));
      await t.pump(const Duration(milliseconds: 150));
      shot('ripple_${name}_pressed');
      await settle(t, const Duration(milliseconds: 500));
      await g.up();
      await settle(t, const Duration(milliseconds: 600));
      // Whatever the tap opened: back out to a page.
      while (find.byType(KuberBottomSheet).evaluate().isNotEmpty) {
        await closeSheet(t);
      }
      expectNoErrors(t);
    }

    try {
      await eachTheme(t, () async {
        await press('history', '/history', find.byType(KuberInkWell));
        await press('accounts', '/more/accounts', find.byType(AccountsScreen));
        await press('sms_import', '/more/sms-import', find.byType(SmsImportScreen));
        await press('advanced_analytics', '/advanced-analytics', find.byType(AdvancedAnalyticsLanding));
        await press('about', '/more/about', find.byType(AboutScreen));
        // More search: open it, type, press the first result row.
        await openMoreSearch(t);
        await typeInPill(t, 'acc');
        await pumpUntil(t, find.byType(KuberInkWell), reason: 'more search results');
        final g = await t.startGesture(t.getCenter(firstRow()));
        await t.pump(const Duration(milliseconds: 150));
        await t.pump(const Duration(milliseconds: 150));
        shot('ripple_more_search_pressed');
        await g.up();
        await settle(t, const Duration(milliseconds: 600));
        while (find.byType(KuberBottomSheet).evaluate().isNotEmpty) {
          await closeSheet(t);
        }
        await go(t, '/');
      });
    } finally {
      await restore(t, startTier);
    }
  });

  // 4. Upcoming events card ------------------------------------------------
  smokeTest('v7.1.1 upcoming: View all opens the full screen', (t) async {
    await start(t);
    final wasOn = await upcomingOnHome(t, true);
    await go(t, '/');
    await settle(t, const Duration(seconds: 2));
    final viewAll = find.text(en.wdgViewAll);
    await scrollTo(t, find.text(en.ueTitle.toUpperCase()));
    await settle(t, const Duration(milliseconds: 800));
    expect(find.text('Next 30 days'), findsNothing);
    expect(viewAll, findsWidgets);
    await eachTheme(t, () async => shotWait(t, 'upcoming_card'));
    // The card's own "View all" (Quick add has one too): the one on the card row.
    final titleY = t.getCenter(find.text(en.ueTitle.toUpperCase()).first).dy;
    final candidates = viewAll.evaluate().map((e) => e.renderObject).whereType<RenderBox>();
    final mine = candidates.reduce((a, b) =>
        (a.localToGlobal(Offset.zero).dy - titleY).abs() < (b.localToGlobal(Offset.zero).dy - titleY).abs()
            ? a
            : b);
    await t.tapAt(mine.localToGlobal(mine.size.center(Offset.zero)));
    await pumpUntil(t, find.byType(UpcomingEventsFullScreen), reason: 'full screen');
    await settle(t, const Duration(seconds: 1));
    shot('upcoming_full');
    expectNoErrors(t);
    await back(t);
    await upcomingOnHome(t, wasOn);
  });

  // 5. Welcome replay at every motion level --------------------------------
  smokeTest('v7.1.1 welcome: replay pages, Custom dashboards, motion levels', (t) async {
    final c = await start(t);
    try {
      for (final p in [MotionPreference.expressive, MotionPreference.subtle, MotionPreference.off]) {
        await c.read(motionPreferenceProvider.notifier).set(p);
        await settle(t, const Duration(milliseconds: 500));
        variant = p.name;
        await push(t, '/onboarding?replay=true');
        await pumpUntil(t, find.byType(OnboardingFlow));
        await settle(t, const Duration(seconds: 2));
        var sawDashboards = false;
        for (var page = 0; page <= 5; page++) {
          await settle(t, const Duration(milliseconds: 2200));
          if (find.text(en.trialFeatDash).evaluate().isNotEmpty) {
            sawDashboards = true;
            expect(find.text('Reminders'), findsNothing, reason: 'Reminders gone from Signature tools');
          }
          shot('welcome_page$page');
          expectNoErrors(t);
          final done = find.text(en.homeV33TourDone);
          final primary = find.byType(AppButton).last;
          await t.tap(primary, warnIfMissed: false);
          if (done.evaluate().isNotEmpty && page == 5) break;
          await settle(t, const Duration(milliseconds: 600));
        }
        expect(sawDashboards, isTrue, reason: 'Signature tools page showed Custom dashboards');
        await settle(t, const Duration(seconds: 2));
        if (find.byType(OnboardingFlow).evaluate().isNotEmpty) await back(t);
        await go(t, '/');
      }
    } finally {
      await c.read(motionPreferenceProvider.notifier).set(MotionPreference.auto);
    }
  });

  // 6. More search ---------------------------------------------------------
  smokeTest('v7.1.1 search: dashboards, calculations, themes, widgets', (t) async {
    final c = await start(t);
    final startTier = DebugEntitlementOverride.tier;
    await setPlan(t, 'subscribed');
    try {
      final repo = c.read(savedFilterRepositoryProvider);
      if (!await repo.nameTaken('V711 Dash')) {
        await repo.saveNew(
            'V711 Dash',
            const AhView(charts: [
              AhChartSpec(AhChartType.donut, AhChartSplit.category, AhChartMeasure.total),
              AhChartSpec(AhChartType.bars, AhChartSplit.month, AhChartMeasure.total),
            ]));
      }
      final dash = (await db.savedFilters.filter().nameEqualTo('V711 Dash').findFirst())!;
      if (await db.savedCalculations.filter().nameEqualTo('V711 Calc').findFirst() == null) {
        await c.read(savedCalculationsProvider.notifier).create(
            tool: 'emi-calculator',
            name: 'V711 Calc',
            inputsJson: '{}',
            summary: 'V711 saved calculation');
      }
      // ponytail: no budget fixture, Budget has no name and is matched by category.
      await settle(t, const Duration(seconds: 1));

      await eachTheme(t, () async {
        await openMoreSearch(t);
        await typeInPill(t, 'V711');
        await pumpUntil(t, find.text('V711 Dash'), reason: 'dashboard result');
        expect(find.text('V711 Calc'), findsWidgets, reason: 'saved calculation result');
        await shotWait(t, 'search_v711');

        final theme = themeFamilyName(kSelectableVariants.first);
        await typeInPill(t, theme);
        await pumpUntil(t, find.text(theme), reason: 'theme result');
        await shotWait(t, 'search_theme');

        final wname = widgetName(l10n(t), kWidgetSpecs.first.kind);
        await typeInPill(t, wname);
        await pumpUntil(t, find.text(wname), reason: 'widget result');
        await shotWait(t, 'search_widget');

        await typeInPill(t, 'V711');
        await pumpUntil(t, find.text('V711 Dash'));
        await t.tap(find.text('V711 Dash').first, warnIfMissed: false);
        await pumpUntil(t, find.byType(AdvancedHistoryScreen), reason: 'dashboard opened');
        await settle(t, const Duration(seconds: 2));
        expect(c.read(ahViewProvider).savedId, dash.id, reason: 'saved view applied');
        await shotWait(t, 'search_dashboard_opened');
        expectNoErrors(t);
        await go(t, '/');
      });
    } finally {
      await restore(t, startTier);
    }
  });

  // 7. History search ------------------------------------------------------
  smokeTest('v7.1.1 history search: pill, tick, filter button', (t) async {
    final c = await start(t);
    await eachTheme(t, () async {
      c.read(historyFilterProvider.notifier).setSearchQuery(null);
      await go(t, '/history');
      await settle(t, const Duration(seconds: 1));
      final trailing = find.byKey(TutorialStepKeys.historyFilterIcon);
      expect(find.descendant(of: trailing, matching: find.byIcon(Icons.tune_rounded)), findsOneWidget);
      await t.tap(find.byKey(const ValueKey('search_icon')), warnIfMissed: false);
      await pumpUntil(t, find.byType(KuberSearchPill));
      await settle(t, const Duration(milliseconds: 800));
      expect(find.descendant(of: trailing, matching: find.byIcon(Icons.check_rounded)), findsOneWidget,
          reason: 'trailing button is a check while searching');
      await typeInPill(t, 'a');
      await shotWait(t, 'history_search_open');
      await t.tap(trailing, warnIfMissed: false);
      await settle(t, const Duration(seconds: 1));
      expect(c.read(historyFilterProvider).searchQuery, 'a', reason: 'filter applied');
      await shotWait(t, 'history_search_applied');
      // Back out of the pill: the filter button returns.
      final back = find.descendant(
          of: find.byType(KuberSearchPill), matching: find.byIcon(Icons.arrow_back_rounded));
      if (back.evaluate().isNotEmpty) {
        await t.tap(back.first, warnIfMissed: false);
        await settle(t, const Duration(seconds: 1));
      }
      expect(find.descendant(of: trailing, matching: find.byIcon(Icons.tune_rounded)), findsOneWidget,
          reason: 'filter button is back');
      await shotWait(t, 'history_search_closed');
      c.read(historyFilterProvider.notifier).setSearchQuery(null);
      expectNoErrors(t);
    });
  });

  // 8. Charts (bar corners) --------------------------------------------------
  smokeTest('v7.1.1 charts: bar corners', (t) async {
    await start(t);
    final startTier = DebugEntitlementOverride.tier;
    await setPlan(t, 'subscribed');
    try {
      await eachTheme(t, () async {
        await go(t, '/');
        await settle(t, const Duration(seconds: 2));
        await shotWait(t, 'charts_home', const Duration(milliseconds: 800));
        await t.scrollUntilVisible(find.byType(CustomPaint).last, 300,
            scrollable: find.byType(Scrollable).first, maxScrolls: 4);
        shot('charts_home_scrolled');
        await go(t, '/analytics');
        await settle(t, const Duration(seconds: 2));
        await shotWait(t, 'charts_analytics', const Duration(milliseconds: 800));
        await push(t, '/advanced-analytics');
        await pumpUntil(t, find.byType(AdvancedAnalyticsLanding));
        await settle(t, const Duration(seconds: 2));
        shot('charts_advanced_analytics');
        await t.drag(find.byType(Scrollable).first, const Offset(0, -500));
        await shotWait(t, 'charts_advanced_analytics_2', const Duration(milliseconds: 800));
        await back(t);
        await go(t, '/more/charts');
        await pumpUntil(t, find.byType(ChartsScreen));
        await settle(t, const Duration(seconds: 2));
        await shotWait(t, 'charts_more_charts', const Duration(milliseconds: 800));
        await go(t, '/');
        expectNoErrors(t);
      });
    } finally {
      await restore(t, startTier);
    }
  });

  // 9. Large font ----------------------------------------------------------
  smokeTest('v7.1.1 large font 2.0: sheets and rows', (t) async {
    final c = await start(t);
    final startTier = DebugEntitlementOverride.tier;
    final startOn = c.read(shakeToAddProvider);
    final upcomingWas = await upcomingOnHome(t, true);
    t.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    variant = '2x';
    try {
      await setPlan(t, 'free');
      await c.read(shakeToAddProvider.notifier).set(true);
      await settle(t, const Duration(seconds: 1));

      await go(t, '/');
      await push(t, '/pro');
      await scrollTo(t, find.byType(KuberComparisonTable));
      final row = kProComparisonRows.whereType<ComparisonRow>().first;
      final label = find.descendant(
          of: find.byType(KuberComparisonTable), matching: find.text(row.feature));
      await reveal(t, label.first);
      await t.pump();
      shot('large_pro_table');
      await t.tap(label.first, warnIfMissed: false);
      await pumpUntil(t, find.byType(ProFeatureSheet));
      await shotWait(t, 'large_pro_sheet');
      expectNoErrors(t);
      await closeSheet(t);
      await back(t);

      await go(t, '/more/settings/preferences');
      await pumpUntil(t, find.text(en.shakeTitle));
      await reveal(t, find.text(en.shakeTitle));
      await shotWait(t, 'large_shake_rows');
      expectNoErrors(t);

      await go(t, '/more/about');
      await pumpUntil(t, find.byType(AboutScreen));
      await t.scrollUntilVisible(find.text(en.aboutChangelogTitle), 250,
          scrollable: find.byType(Scrollable).first, maxScrolls: 80);
      await t.drag(find.byType(Scrollable).first, const Offset(0, -200));
      await shotWait(t, 'large_about_buttons');
      expectNoErrors(t);

      await go(t, '/');
      await scrollTo(t, find.text(en.ueTitle.toUpperCase()));
      await shotWait(t, 'large_upcoming_card');
      expectNoErrors(t);
    } finally {
      await c.read(shakeToAddProvider.notifier).set(startOn);
      await upcomingOnHome(t, upcomingWas);
      await restore(t, startTier);
    }
  });
}
