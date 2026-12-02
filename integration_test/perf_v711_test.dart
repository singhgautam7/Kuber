// v7.1.1 perf harness. Same 20,000 txn / 7 year ledger as perf_v71_test.dart.
// Profile timings (run the same file on main for the baseline):
//   flutter drive --profile --driver=test_driver/perf_v711_driver.dart \
//     --target=integration_test/perf_v711_test.dart -d <device>
// Output: `KUBER_PERF <key> {...}` lines plus a final `KUBER_PERF {report}`.
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/accounts/screens/accounts_screen.dart';
import 'package:kuber/features/advanced_analytics/screens/advanced_analytics_landing.dart';
import 'package:kuber/features/advanced_history/data/saved_filter.dart';
import 'package:kuber/features/advanced_history/models/ah_view.dart';
import 'package:kuber/features/advanced_history/providers/ah_providers.dart';
import 'package:kuber/features/advanced_history/screens/advanced_history_screen.dart';
import 'package:kuber/features/analytics/screens/analytics_screen.dart';
import 'package:kuber/features/dashboard/screens/dashboard_screen.dart';
import 'package:kuber/features/more/screens/more_search_screen.dart';
import 'package:kuber/features/onboarding/screens/onboarding_flow.dart';
import 'package:kuber/features/sms_import/screens/sms_import_screen.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/screens/add_transaction_screen.dart';
import 'package:kuber/features/transactions/widgets/category_picker_sheet.dart';
import 'package:kuber/features/tutorial/models/tutorial_step_keys.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';
import 'package:kuber/shared/widgets/kuber_list.dart';
import 'package:kuber/shared/widgets/kuber_search_pill.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final report = <String, dynamic>{'mode': kProfileMode ? 'profile' : 'debug'};

  testWidgets('perf v711', (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    for (final k in [
      PrefsKeys.seenInfoAccounts,
      PrefsKeys.seenInfoLoans,
      PrefsKeys.seenInfoLedger,
      PrefsKeys.seenInfoInvestments,
    ]) {
      await prefs.setBool(k, true);
    }
    await boot(t);
    await seedLargeLedger();
    final c = container(t);
    report['txns'] = await db.transactions.count();

    // ---- PerfDash fixture (idempotent) ----
    var perfDash = false;
    try {
      final repo = c.read(savedFilterRepositoryProvider);
      if (!await repo.nameTaken('PerfDash')) {
        await repo.saveNew(
            'PerfDash',
            const AhView(charts: [
              AhChartSpec(AhChartType.donut, AhChartSplit.category, AhChartMeasure.total),
              AhChartSpec(AhChartType.bars, AhChartSplit.month, AhChartMeasure.total),
              AhChartSpec(AhChartType.line, AhChartSplit.month, AhChartMeasure.count),
            ]));
      }
      perfDash = true;
    } catch (e) {
      debugPrint('KUBER_PERF PerfDash error $e');
    }
    report['perfDash'] = perfDash;
    await settle(t, const Duration(seconds: 4)); // on-open batch + tab warm-up

    // ---- helpers (as perf_v71) ----
    double p(List<double> l, double q) => l.isEmpty ? 0 : l[min(l.length - 1, (l.length * q).floor())];
    double median(List<num> l) {
      final s = l.map((e) => e.toDouble()).toList()..sort();
      if (s.isEmpty) return 0;
      return s.length.isOdd ? s[s.length ~/ 2] : (s[s.length ~/ 2 - 1] + s[s.length ~/ 2]) / 2;
    }

    Future<void> frames(String key, Future<Map<String, dynamic>?> Function() body) async {
      final timings = <FrameTiming>[];
      void cb(List<FrameTiming> l) => timings.addAll(l);
      SchedulerBinding.instance.addTimingsCallback(cb);
      try {
        final sw = Stopwatch()..start();
        final extra = await body();
        final wall = sw.elapsedMilliseconds;
        await settle(t, const Duration(milliseconds: 500));
        final build = timings.map((f) => f.buildDuration.inMicroseconds / 1000).toList()..sort();
        final raster = timings.map((f) => f.rasterDuration.inMicroseconds / 1000).toList()..sort();
        report[key] = {
          'wallMs': wall,
          'frames': timings.length,
          'jank>16.7': timings.where((f) => f.totalSpan.inMicroseconds > 16700).length,
          'buildP90': p(build, .9),
          'buildMax': build.isEmpty ? 0 : build.last,
          'rasterP90': p(raster, .9),
          'rasterMax': raster.isEmpty ? 0 : raster.last,
          ...?extra,
        };
        debugPrint('KUBER_PERF $key ${report[key]}');
      } catch (e) {
        report[key] = {'error': '$e'};
        debugPrint('KUBER_PERF $key error $e');
      } finally {
        SchedulerBinding.instance.removeTimingsCallback(cb);
      }
    }

    Future<({int first, int ready})> timeOpen(Future<void> Function() trigger, Finder appears,
        {Finder? ready}) async {
      final sw = Stopwatch()..start();
      await trigger();
      var first = -1;
      final end = DateTime.now().add(const Duration(seconds: 8));
      while (DateTime.now().isBefore(end)) {
        await t.pump(const Duration(milliseconds: 16));
        if (appears.evaluate().isEmpty) continue;
        first = first < 0 ? sw.elapsedMilliseconds : first;
        final anim = ModalRoute.of(appears.evaluate().first)?.animation;
        final done = anim == null || anim.status == AnimationStatus.completed;
        if (done && (ready == null || ready.evaluate().isNotEmpty)) {
          return (first: first, ready: sw.elapsedMilliseconds);
        }
      }
      fail('open timed out: $appears');
    }

    Map<String, dynamic> openStats(List<({int first, int ready})> r) => {
          'firstFrameMs': r.map((e) => e.first).toList(),
          'firstFrameMedianMs': median(r.map((e) => e.first).toList()),
          'interactiveMs': r.map((e) => e.ready).toList(),
          'interactiveMedianMs': median(r.map((e) => e.ready).toList()),
        };

    Future<void> flings(int n, {double dy = 900}) async {
      final size = t.view.physicalSize / t.view.devicePixelRatio;
      final at = Offset(size.width / 2, size.height * 0.55);
      for (var i = 0; i < n; i++) {
        await t.flingFrom(at, Offset(0, -dy), 2500);
        await settle(t, const Duration(milliseconds: 700));
      }
      for (var i = 0; i < n; i++) {
        await t.flingFrom(at, Offset(0, dy), 2500);
        await settle(t, const Duration(milliseconds: 700));
      }
    }

    final router = c.read(routerProvider);
    Future<void> pop() async {
      if (router.canPop()) router.pop();
      await settle(t, const Duration(milliseconds: 700));
    }

    // Wraps a section: logs `KUBER_PERF <key> error <e>` and continues.
    // --dart-define=PERF_ONLY=welcome_anim,more_search runs just those sections.
    const only = String.fromEnvironment('PERF_ONLY');
    Future<void> section(String key, Future<void> Function() body) async {
      if (only.isNotEmpty && !only.split(',').contains(key)) return;
      debugPrint('KUBER_PERF_SECTION $key');
      try {
        await body();
      } catch (e) {
        report['${key}_error'] = '$e';
        debugPrint('KUBER_PERF $key error $e');
        try {
          while (router.canPop()) {
            router.pop();
            await settle(t, const Duration(milliseconds: 300));
          }
          await go(t, '/');
        } catch (_) {}
      }
    }

    // Open a tab 5 times: leave to /more, then go to [path].
    Future<void> tabOpen(String key, String path, Finder screen) => section(key, () async {
          final r = <({int first, int ready})>[];
          for (var i = 0; i < 5; i++) {
            await go(t, path == '/more' ? '/history' : '/more');
            await settle(t, const Duration(milliseconds: 300));
            r.add(await timeOpen(() async => router.go(path), screen));
            await settle(t, const Duration(milliseconds: 500));
          }
          report[key] = openStats(r);
          debugPrint('KUBER_PERF $key ${report[key]}');
        });

    // Push a route 5 times (median), then pop.
    Future<void> pushOpen(String key, String path, Finder screen, {Future<void> Function()? before}) =>
        section(key, () async {
          final r = <({int first, int ready})>[];
          for (var i = 0; i < 5; i++) {
            await before?.call();
            r.add(await timeOpen(() async => router.push<void>(path).ignore(), screen));
            await settle(t, const Duration(milliseconds: 500));
            await pop();
          }
          report[key] = openStats(r);
          debugPrint('KUBER_PERF $key ${report[key]}');
        });

    // 1. Home: tab switch back to Home (shell branches keep their state).
    await tabOpen('home_first_frame', '/', find.byType(DashboardScreen));
    await go(t, '/');
    await settle(t, const Duration(seconds: 1));
    await section('home_scroll', () => frames('home_scroll', () async {
          await flings(3);
          return null;
        }));

    // 2. Analytics, Advanced Analytics, dashboards.
    await tabOpen('analytics_open', '/analytics', find.byType(AnalyticsScreen));
    await go(t, '/');
    await pushOpen('advanced_analytics_open', '/advanced-analytics', find.byType(AdvancedAnalyticsLanding));
    await section('advanced_analytics_scroll', () async {
      router.push<void>('/advanced-analytics').ignore();
      await pumpUntil(t, find.byType(AdvancedAnalyticsLanding));
      await settle(t, const Duration(seconds: 1));
      await frames('advanced_analytics_scroll', () async {
        await flings(3);
        return null;
      });
      await pop();
    });
    if (perfDash) {
      await pushOpen('dashboard_open', '/advanced-history', find.byType(AdvancedHistoryScreen), before: () async {
        final f = (await db.savedFilters.filter().nameEqualTo('PerfDash').findFirst())!;
        c.read(ahViewProvider.notifier).applySaved(f);
      });
    }
    await go(t, '/');

    // 3. History scroll.
    await section('history_scroll', () async {
      await go(t, '/history');
      await settle(t, const Duration(seconds: 1));
      await frames('history_scroll', () async {
        await flings(3, dy: 1400);
        return null;
      });
    });

    // 4. More search.
    await section('more_search', () async {
      await go(t, '/more');
      await settle(t, const Duration(seconds: 1));
      final screen = find.byType(MoreSearchScreen);
      final results = find.descendant(of: screen, matching: find.byType(KuberGroup));
      final searchBtn = find.byIcon(Icons.search_rounded);
      await t.tap(searchBtn.first, warnIfMissed: false);
      await pumpUntil(t, find.byType(KuberSearchPill));
      await settle(t, const Duration(milliseconds: 800));
      // enterText does not reach the field on a device: set the controller,
      // then call the pill's onChanged as typing does.
      Future<void> type(String s) async {
        final pill = t.widget<KuberSearchPill>(find.byType(KuberSearchPill));
        pill.controller.value =
            TextEditingValue(text: s, selection: TextSelection.collapsed(offset: s.length));
        pill.onChanged(s);
      }

      final ms = <int>[];
      for (var i = 0; i < 5; i++) {
        final sw = Stopwatch()..start();
        await type('acc');
        var got = -1;
        final end = DateTime.now().add(const Duration(seconds: 5));
        while (DateTime.now().isBefore(end)) {
          await t.pump(const Duration(milliseconds: 16));
          if (results.evaluate().isNotEmpty) {
            got = sw.elapsedMilliseconds;
            break;
          }
        }
        ms.add(got);
        await type('');
        await settle(t, const Duration(milliseconds: 600));
      }
      report['more_search'] = {'firstResultMs': ms, 'firstResultMedianMs': median(ms), 'note': '-1 = no result in 5 s'};
      debugPrint('KUBER_PERF more_search ${report['more_search']}');

      await frames('more_search_typing', () async {
        const word = 'currency';
        var shown = 0;
        for (var i = 1; i <= word.length; i++) {
          await type(word.substring(0, i));
          await settle(t, const Duration(milliseconds: 120));
          if (results.evaluate().isNotEmpty) shown++;
        }
        await settle(t, const Duration(milliseconds: 600));
        return {'stepsWithResults': shown};
      });
      await type('');
      await pop();
    });
    await go(t, '/');

    // 5. Accounts / SMS import scroll.
    await section('accounts_scroll', () async {
      router.push<void>('/more/accounts').ignore();
      await pumpUntil(t, find.byType(AccountsScreen));
      await settle(t, const Duration(seconds: 1));
      await frames('accounts_scroll', () async {
        await flings(3);
        return null;
      });
      await pop();
    });
    await section('sms_import_scroll', () async {
      // No debug/mock inbox path exists in lib/features/sms_import: records whatever renders.
      router.push<void>('/more/sms-import').ignore();
      await pumpUntil(t, find.byType(SmsImportScreen));
      await settle(t, const Duration(seconds: 2));
      await frames('sms_import_scroll', () async {
        await flings(3);
        return {'note': 'empty inbox'};
      });
      await pop();
    });

    // 6. Welcome animations (replay: Welcome + the 5 Why Kuber pages; saves nothing).
    await section('welcome_anim', () async {
      router.push<void>('/onboarding?replay=true').ignore();
      await pumpUntil(t, find.byType(OnboardingFlow));
      await frames('welcome_anim', () async {
        final pc = t.widget<PageView>(find.byType(PageView).first).controller!;
        final n = pc.hasClients ? 6 : 1;
        for (var i = 0; i < n; i++) {
          if (i > 0) {
            // Not awaited: the PageView's own future can outlive the page.
            pc.animateToPage(i, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic).ignore();
          }
          await settle(t, const Duration(milliseconds: 700));
        }
        return {'pagesVisited': n};
      });
      await pop();
    });
    await prefs.setBool(PrefsKeys.onboarded, true);

    // 7. Category picker open from Add Transaction (5 opens): the frames
    // while the sheet builds and animates in. Cells = category tiles built.
    await section('category_picker_open', () async {
      router.push<void>('/add-transaction').ignore();
      await pumpUntil(t, find.byType(AddTransactionScreen));
      await settle(t, const Duration(seconds: 1));
      final maxes = <double>[], sums = <double>[], janks = <int>[];
      var cells = 0;
      for (var i = 0; i < 10; i++) {
        final timings = <FrameTiming>[];
        void cb(List<FrameTiming> l) => timings.addAll(l);
        SchedulerBinding.instance.addTimingsCallback(cb);
        await t.tap(find.byKey(TutorialStepKeys.categoryPicker));
        await pumpUntil(t, find.byType(CategoryPickerSheet));
        await settle(t, const Duration(milliseconds: 1500)); // anim + timing batch
        SchedulerBinding.instance.removeTimingsCallback(cb);
        cells = find.descendant(of: find.byType(CategoryPickerSheet), matching: find.byType(KuberInkWell), skipOffstage: false).evaluate().length;
        final build = timings.map((f) => f.buildDuration.inMicroseconds / 1000).toList();
        maxes.add(build.isEmpty ? 0 : build.reduce(max));
        sums.add(build.fold(0.0, (a, b) => a + b));
        janks.add(timings.where((f) => f.totalSpan.inMicroseconds > 16700).length);
        Navigator.of(t.element(find.byType(CategoryPickerSheet))).pop();
        await settle(t, const Duration(milliseconds: 800));
      }
      report['category_picker_open'] = {
        'cells': cells,
        'buildMaxMs': maxes,
        'buildMaxMedianMs': median(maxes),
        'buildSumMs': sums,
        'buildSumMedianMs': median(sums),
        'jank>16.7': janks,
      };
      debugPrint('KUBER_PERF category_picker_open ${report['category_picker_open']}');
      await pop();
    });

    binding.reportData = report;
    debugPrint('KUBER_PERF ${report.toString()}');
  }, timeout: const Timeout(Duration(minutes: 45)));
}
