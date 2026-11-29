// v7.1.0 perf harness (specs/v7.1.0/performance.md). Same 20,000 txn / 7 year
// ledger as perf_v7c_test.dart, plus one loan (EMIs posted), one lent ledger
// entry and one investment (contribution txn). Profile timings:
//   flutter drive --profile --driver=test_driver/perf_v71_driver.dart \
//     --target=integration_test/perf_v71_test.dart -d <device>
// Cold start / memory come from `am start -W` / `dumpsys meminfo`.
import 'dart:io';
import 'dart:math';

import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/schedule/schedule.dart';
import 'package:kuber/core/schedule/schedule_engine.dart';
import 'package:kuber/core/services/csv_service.dart';
import 'package:kuber/core/services/data_service.dart';
import 'package:kuber/core/services/widget_sync_service.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/investments/data/investment.dart';
import 'package:kuber/features/investments/domain/investment_service.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/investments/widgets/holding_sheet.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/ledger/widgets/ledger_detail_sheet.dart';
import 'package:kuber/features/loans/data/loan.dart';
import 'package:kuber/features/loans/domain/loan_service.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/loans/widgets/loan_sheet.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/features/transactions/screens/add_transaction_screen.dart';
import 'package:kuber/features/transactions/data/transaction_suggestion.dart';
import 'package:kuber/features/transactions/services/linked_mismatch_check.dart';
import 'package:kuber/features/transactions/services/suggestion_service.dart';
import 'package:kuber/features/transactions/widgets/transaction_row.dart';
import 'package:kuber/features/transactions/widgets/transaction_suggestion_overlay.dart';
import 'package:kuber/features/tutorial/models/tutorial_step_keys.dart';
import 'package:kuber/shared/widgets/kuber_nav_bar.dart' show KuberNavFab;
import 'package:kuber/shared/widgets/transaction_detail_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  final report = <String, dynamic>{'mode': kProfileMode ? 'profile' : 'debug'};

  testWidgets('perf v71', (t) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    for (final k in [PrefsKeys.seenInfoLoans, PrefsKeys.seenInfoLedger, PrefsKeys.seenInfoInvestments]) {
      await prefs.setBool(k, true);
    }
    await boot(t);
    await seedLargeLedger();
    final c = container(t);

    // ---- Extra fixtures (idempotent: the AVD keeps its data between runs) ----
    final acc = (await db.accounts.where().findFirst())!;
    final cat = (await db.categorys.where().findFirst())!;
    if (await db.loans.filter().nameEqualTo('PerfLoan').isEmpty()) {
      final now = DateTime.now();
      final start = DateTime(now.year, now.month - 12, 5);
      final s = scheduleFrom(start: start, endType: ScheduleEnd.afterCount, endCount: 36)
        ..autoRecord = false;
      final l = await LoanService(db).save(
          Loan()
            ..name = 'PerfLoan'
            ..loanType = 'personal'
            ..lenderName = 'Bank'
            ..accountId = '${acc.id}'
            ..principalAmount = 500000
            ..emiAmount = 16000
            ..mode = LoanMode.advanced
            ..annualRate = 12
            ..tenureMonths = 36
            ..loanStartDate = start,
          s,
          isNew: true);
      await LoanService(db).addPastEmis(l);
    }
    if (await db.ledgers.filter().personNameEqualTo('PerfPerson').isEmpty()) {
      await c.read(ledgerListProvider.notifier).addLedger(
          personName: 'PerfPerson',
          type: 'lent',
          amount: 5000,
          accountId: '${acc.id}',
          categoryId: '${cat.id}');
    }
    if (await db.investments.filter().nameEqualTo('PerfFund').isEmpty()) {
      await InvestmentService(db).create(
          Investment()
            ..name = 'PerfFund'
            ..investmentType = 'mutual_fund'
            ..accountId = '${acc.id}'
            ..currentValue = 52000
            ..investedAmount = 50000,
          firstAmount: 50000,
          firstDate: DateTime.now().subtract(const Duration(days: 30)));
    }
    await SuggestionService(db).rebuildAll(); // seedLargeLedger bypasses suggestions
    c
      ..invalidate(transactionListProvider)
      ..invalidate(loanListProvider)
      ..invalidate(ledgerListProvider)
      ..invalidate(investmentListProvider);
    report['txns'] = await db.transactions.count();
    if (await db.transactionSuggestions.count() == 0) await c.read(suggestionServiceProvider).rebuildAll();
    await settle(t, const Duration(seconds: 4)); // on-open batch + tab warm-up

    // ---- helpers ----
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
      final sw = Stopwatch()..start();
      final extra = await body();
      final wall = sw.elapsedMilliseconds;
      await settle(t, const Duration(milliseconds: 500));
      SchedulerBinding.instance.removeTimingsCallback(cb);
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
    }

    // Wall-clock from [trigger] to the first frame where [appears] is in the
    // tree, and to "interactive": that route's animation completed and
    // [ready] (if any) is present. Frames are pumped, never pumpAndSettle.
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
      debugPrint('KUBER_PERF timeout at ${c.read(routerProvider).state.uri} fabs=${find.byType(KuberNavFab).evaluate().length}');
      dumpTexts(t, 'timeout');
      fail('open timed out: $appears');
    }

    Map<String, dynamic> openStats(List<({int first, int ready})> r) => {
          'firstFrameMs': r.map((e) => e.first).toList(),
          'firstFrameMedianMs': median(r.map((e) => e.first).toList()),
          'interactiveMs': r.map((e) => e.ready).toList(),
          'interactiveMedianMs': median(r.map((e) => e.ready).toList()),
        };

    final router = c.read(routerProvider);
    final addScreen = find.byType(AddTransactionScreen);
    final nameField = find.byKey(TutorialStepKeys.descriptionField);
    Future<void> closeAdd() async {
      if (router.canPop()) router.pop();
      await settle(t, const Duration(milliseconds: 700));
    }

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

    // ---- Home / Analytics, as v7c ----
    await frames('homeScroll', () async {
      await flings(3);
      return null;
    });
    await go(t, '/more');
    await frames('analyticsFirstOpen', () async {
      await go(t, '/analytics');
      await settle(t, const Duration(milliseconds: 1500));
      return null;
    });
    await go(t, '/');
    await settle(t, const Duration(seconds: 1));

    // ---- add_txn_open_fab: tap the + button, 5 times ----
    final fab = find.byType(KuberNavFab);
    await frames('add_txn_open_fab', () async {
      final r = <({int first, int ready})>[];
      for (var i = 0; i < 5; i++) {
        r.add(await timeOpen(() => t.tap(fab.first, warnIfMissed: false), addScreen, ready: nameField));
        await settle(t, const Duration(milliseconds: 300));
        await closeAdd();
      }
      return openStats(r);
    });

    // ---- add_txn_open_suggestion: prefilled entry ----
    // ponytail: no Home suggestion opens Add transaction deterministically, so this
    // pushes the route with the query a prefilled entry uses (name, amount, category).
    await frames('add_txn_open_suggestion', () async {
      final r = <({int first, int ready})>[];
      for (var i = 0; i < 5; i++) {
        r.add(await timeOpen(
            () async => router.push<void>(
                '/add-transaction?name=Swiggy&amount=250&categoryId=${cat.id}&accountId=${acc.id}').ignore(),
            addScreen,
            ready: nameField));
        await settle(t, const Duration(milliseconds: 300));
        await closeAdd();
      }
      return openStats(r);
    });

    // ---- add_txn_typing: 8 chars, 120 ms apart, suggestions overlay live ----
    await timeOpen(() async => router.push<void>('/add-transaction').ignore(), addScreen, ready: nameField);
    await settle(t, const Duration(milliseconds: 500));
    await t.showKeyboard(nameField);
    await settle(t, const Duration(milliseconds: 300));
    await frames('add_txn_typing', () async {
      var shown = 0;
      const word = 'Groceries';
      for (var i = 1; i <= 8; i++) {
        // enterText does not reach the field on a device (real IME); set the controller, as typing does.
        final ctrl = t.widget<TextField>(nameField).controller!;
        ctrl.value = TextEditingValue(
            text: word.substring(0, i), selection: TextSelection.collapsed(offset: i));
        await settle(t, const Duration(milliseconds: 120));
        if (find.byType(TransactionSuggestionOverlay).evaluate().isNotEmpty) shown++;
      }
      await settle(t, const Duration(milliseconds: 600));
      return {
        'overlayShownSteps': shown,
        'overlayAfterSettle': find.byType(TransactionSuggestionOverlay).evaluate().length,
        'suggestionRows': await db.transactionSuggestions.count(),
        'groceriesTexts': find.text('Groceries').evaluate().length,
        'focused': FocusManager.instance.primaryFocus?.hasPrimaryFocus,
        'searchGro': (await c.read(suggestionServiceProvider).search('gro')).length,
      };
    });
    await closeAdd();

    // ---- history ----
    await go(t, '/history');
    await settle(t, const Duration(seconds: 1));
    await frames('history_scroll', () async {
      await flings(3, dy: 1400);
      return null;
    });
    await settle(t, const Duration(seconds: 1));
    final detail = find.byType(TransactionDetailSheet);
    await frames('history_open_txn', () async {
      final r = <({int first, int ready})>[];
      for (var i = 0; i < 5; i++) {
        final row = find.byType(TransactionRow).at(2);
        await reveal(t, row);
        await t.pump();
        r.add(await timeOpen(() => t.tap(row, warnIfMissed: false), detail));
        await settle(t, const Duration(milliseconds: 300));
        rootNavigatorKey.currentState!.pop();
        await settle(t, const Duration(milliseconds: 700));
      }
      return openStats(r);
    });

    // ---- loan / ledger / investment sheets, 3 times each ----
    Future<void> sheetSection(String key, String route, String rowText, Type sheet) async {
      await go(t, route);
      await settle(t, const Duration(seconds: 1));
      await frames(key, () async {
        final r = <({int first, int ready})>[];
        for (var i = 0; i < 3; i++) {
          final row = find.text(rowText);
          await pumpUntil(t, row, reason: rowText);
          await reveal(t, row.first);
          await t.pump();
          final hit = row.first;
          r.add(await timeOpen(() => t.tap(hit, warnIfMissed: false), find.byType(sheet)));
          await settle(t, const Duration(milliseconds: 300));
          rootNavigatorKey.currentState!.pop();
          await settle(t, const Duration(milliseconds: 700));
        }
        return openStats(r);
      });
    }

    await sheetSection('loan_sheet', '/more/loans', 'PerfLoan', LoanSheet);
    await sheetSection('ledger_sheet', '/more/ledger', 'PerfPerson', LedgerDetailSheet);
    await sheetSection('investment_sheet', '/more/investments', 'PerfFund', HoldingSheet);
    await go(t, '/');
    await settle(t, const Duration(seconds: 1));

    // ---- widget_update_after_add: save time + full widget sync ----
    // A transaction save does not call WidgetSyncService itself: syncAll runs on
    // open / resume / pause / theme change (app.dart, settings_provider.dart).
    // So both are timed separately, plus the list reload a save triggers.
    final saveMs = <int>[], reloadMs = <int>[], syncMs = <int>[];
    for (var i = 0; i < 5; i++) {
      final now = DateTime.now();
      final tx = Transaction()
        ..name = 'PerfSave $i'
        ..nameLower = 'perfsave $i'
        ..amount = 120.0 + i
        ..type = 'expense'
        ..categoryId = '${cat.id}'
        ..accountId = '${acc.id}'
        ..createdAt = now
        ..updatedAt = now;
      final sw = Stopwatch()..start();
      await c.read(transactionListProvider.notifier).add(tx);
      saveMs.add(sw.elapsedMilliseconds);
      await c.read(transactionListProvider.future);
      reloadMs.add(sw.elapsedMilliseconds - saveMs.last);
      await settle(t, const Duration(milliseconds: 300));
    }
    for (var i = 0; i < 5; i++) {
      // v7.1.0: syncAll skips when nothing changed today; time a forced full sync.
      final d = await c.read(widgetSyncServiceProvider).debugSyncAllTimed();
      syncMs.add(d.inMilliseconds);
      await settle(t, const Duration(milliseconds: 300));
    }
    report['widget_update_after_add'] = {
      'saveMs': saveMs,
      'saveMedianMs': median(saveMs),
      'listReloadAfterSaveMs': reloadMs,
      'listReloadMedianMs': median(reloadMs),
      'widgetSyncAllMs': syncMs,
      'widgetSyncAllMedianMs': median(syncMs),
    };
    debugPrint('KUBER_PERF widget_update_after_add ${report['widget_update_after_add']}');
    await db.writeTxn(() => db.transactions.filter().nameStartsWith('PerfSave ').deleteAll());

    // ---- csv_import_6500 (service level, as the Data page does) ----
    {
      const n = 6500;
      final rnd = Random(11);
      final cats = (await db.categorys.where().findAll()).map((e) => e.name).toList();
      final accs = (await db.accounts.where().findAll()).map((e) => e.name).toList();
      final now = DateTime.now();
      final rows = <List<dynamic>>[CsvService.headers];
      for (var i = 0; i < n; i++) {
        final income = rnd.nextInt(10) == 0;
        rows.add([
          '',
          now.subtract(Duration(minutes: rnd.nextInt(60 * 24 * 365 * 3))).toIso8601String(),
          'PerfCsv ${rnd.nextInt(50)}',
          (20 + rnd.nextInt(5000)).toDouble(),
          income ? 'income' : 'expense',
          cats[rnd.nextInt(cats.length)],
          accs[rnd.nextInt(accs.length)],
          '',
          '',
          '',
          '',
          '',
          '',
        ]);
      }
      final file = File('${Directory.systemTemp.path}/perf_v71_6500.csv');
      await file.writeAsString(Csv().encode(rows));
      final text = await file.readAsString(); // the picker hands the UI this string
      final rssBefore = ProcessInfo.currentRss, maxBefore = ProcessInfo.maxRss;
      final sw = Stopwatch()..start();
      final res = await DataService(db).importData(text);
      final ms = sw.elapsedMilliseconds;
      report['csv_import_6500'] = {
        'totalMs': ms,
        'success': res.successCount,
        'failure': res.failureCount,
        'error': res.error,
        'csvBytes': text.length,
        'rssBeforeMB': rssBefore / 1048576,
        'rssAfterMB': ProcessInfo.currentRss / 1048576,
        'maxRssBeforeMB': maxBefore / 1048576,
        'maxRssAfterMB': ProcessInfo.maxRss / 1048576,
      };
      debugPrint('KUBER_PERF csv_import_6500 ${report['csv_import_6500']}');
      await db.writeTxn(() => db.transactions.filter().nameStartsWith('PerfCsv ').deleteAll());
      await file.delete();
    }

    // ---- A5: linked mismatch check on the large fixture (read only) ----
    {
      final before = await db.transactions.count();
      final sw = Stopwatch()..start();
      final m = await checkLinkedTransactions(db);
      final byField = <String, int>{};
      for (final x in m) {
        byField['${x.kind.name}.${x.field}'] = (byField['${x.kind.name}.${x.field}'] ?? 0) + 1;
      }
      report['linked_mismatch_check'] = {
        'ms': sw.elapsedMilliseconds,
        'mismatches': m.length,
        'byKindField': byField,
        'unchanged': await db.transactions.count() == before,
      };
      debugPrint('KUBER_PERF linked_mismatch_check ${report['linked_mismatch_check']}');
    }

    binding.reportData = report;
    debugPrint('KUBER_PERF ${report.toString()}');
  }, timeout: const Timeout(Duration(minutes: 15)));
}
