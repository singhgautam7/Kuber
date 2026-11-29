import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:isar_community/isar.dart';

import '../../features/accounts/data/account.dart';
import '../../features/accounts/providers/account_provider.dart';
import '../../features/budgets/data/budget.dart';
import '../../features/categories/data/category.dart';
import '../../features/ledger/data/ledger.dart';
import '../../features/loans/data/loan.dart';
import '../../features/investments/data/investment.dart';
import '../../features/notes/data/kuber_note.dart';
import '../../features/recurring/data/recurring_rule.dart';
import '../../features/reminders/data/reminder.dart';
import '../../features/sms_import/data/sms_import_repository.dart';
import '../../features/sms_import/data/sms_transaction.dart';
import '../../features/transactions/data/transaction.dart';
import '../../features/transactions/providers/transaction_provider.dart';
import '../../features/upcoming_events/engine/event_aggregator.dart';
import '../../features/settings/providers/settings_provider.dart';
import '../../l10n/app_localizations.dart';
import '../database/isar_service.dart';
import '../theme/kuber_tokens.dart';
import '../utils/formatters.dart';
import '../utils/locale_font.dart';
import 'home_widget_bridge.dart';
import 'widget_payloads.dart';
import 'widget_sync_plan.dart';

/// Owns all Flutter -> native home-screen widget data sync (v7.1.0).
///
/// Data-driven, not timer-driven: Isar `watchLazy` on the collections a widget
/// reads marks the affected [WidgetKind]s, a 1 s debounce batches the changes,
/// and only those kinds are recomputed and pushed. The on-open batch and the
/// pause sync stay (`syncAll`), but once a full sync ran this process they only
/// flush what is pending, plus a full pass when the calendar day changed.
/// Date-driven redraws (month change, "Today") happen natively at midnight from
/// the stored series, without Flutter.
///
/// Saving a transaction never awaits any of this: the watcher fires after the
/// commit and the work runs on its own timer.
class WidgetSyncService {
  WidgetSyncService(this.ref) {
    _debouncer = WidgetSyncDebouncer(onFire: (kinds) => _runKinds(kinds));
  }
  final Ref ref;

  late final WidgetSyncDebouncer _debouncer;

  Isar get _isar => ref.read(isarProvider);
  AppFormatter get _fmt => ref.read(formatterProvider);

  ThemeVariant get _activeVariant {
    final settings = ref.read(settingsProvider).valueOrNull;
    return settings?.themeVariant ?? ref.read(bootThemeProvider).$2;
  }

  /// Fallback colour for rows without a category colour.
  int get _fallbackColor => KuberTokens.of(
        _activeVariant,
        ui.PlatformDispatcher.instance.platformBrightness,
      ).primary.toARGB32();

  AppLocalizations get _l10n => lookupAppLocalizations(AppLocale.current);

  // ---- entry points -------------------------------------------------------------

  bool _didFullSync = false;
  int _lastSyncDay = -1;
  String? _lastTheme;
  Future<void>? _running;
  final Set<WidgetKind> _queued = {};

  /// On-open batch, pause and resume. The first call of a process (or the first
  /// after midnight) syncs everything; later calls only flush pending changes.
  Future<void> syncAll() async {
    _ensureWatching();
    final today = WidgetPayloads.epochDay(DateTime.now());
    // System light / dark mode and font size are part of it: native bakes colours
    // and the large-font layout into each render, so widgets follow a switch when
    // the app next opens (RemoteViews can't follow it by themselves).
    final pd = ui.PlatformDispatcher.instance;
    final theme = '${_activeVariant.name}/${pd.platformBrightness.name}/${pd.textScaleFactor}';
    final themeChanged = _lastTheme != null && _lastTheme != theme;
    if (!_didFullSync || today != _lastSyncDay) {
      _didFullSync = true;
      _lastSyncDay = today;
      _lastTheme = theme;
      _debouncer.dispose();
      await _runKinds(WidgetKind.values.toSet(), theme: true);
      return;
    }
    if (themeChanged) {
      _lastTheme = theme;
      await _syncTheme(broadcast: true);
    }
    _debouncer.flush();
    await _running;
  }

  /// Full pass that ignores the unchanged-payload cache; the perf harness and
  /// the widget settings screen use it. Returns how long it took.
  Future<Duration> debugSyncAllTimed() async {
    final sw = Stopwatch()..start();
    _lastPayload.clear();
    _didFullSync = true;
    _lastSyncDay = WidgetPayloads.epochDay(DateTime.now());
    await _runKinds(WidgetKind.values.toSet(), theme: true);
    sw.stop();
    return sw.elapsed;
  }

  /// Marks [sources] as changed; the work happens after the debounce.
  void markChanged(Iterable<WidgetSource> sources) {
    _debouncer.mark(affectedKinds(sources));
  }

  // ---- watching -----------------------------------------------------------------

  final List<StreamSubscription<void>> _subs = [];
  ProviderSubscription<AppFormatter>? _fmtSub;
  ProviderSubscription<ui.Locale>? _localeSub;
  ProviderSubscription<Object?>? _themeSub;
  Timer? _themeDebounce;

  void _ensureWatching() {
    if (_subs.isNotEmpty) return;
    void watch(Stream<void> s, WidgetSource src) =>
        _subs.add(s.listen((_) => markChanged([src])));
    final isar = _isar;
    watch(isar.transactions.watchLazy(), WidgetSource.transactions);
    watch(isar.accounts.watchLazy(), WidgetSource.accounts);
    watch(isar.budgets.watchLazy(), WidgetSource.budgets);
    watch(isar.categorys.watchLazy(), WidgetSource.categories);
    watch(isar.kuberNotes.watchLazy(), WidgetSource.notes);
    watch(isar.smsTransactions.watchLazy(), WidgetSource.sms);
    watch(isar.reminders.watchLazy(), WidgetSource.schedule);
    watch(isar.loans.watchLazy(), WidgetSource.schedule);
    watch(isar.investments.watchLazy(), WidgetSource.schedule);
    watch(isar.recurringRules.watchLazy(), WidgetSource.schedule);
    // Ledger entries feed both Upcoming events (due dates) and Lent and borrowed.
    _subs.add(isar.ledgers
        .watchLazy()
        .listen((_) => markChanged([WidgetSource.schedule, WidgetSource.ledger])));
    // Currency or number format changed: every amount string is stale.
    _fmtSub = ref.listen<AppFormatter>(formatterProvider, (prev, next) {
      if (prev == null) return;
      if (prev.currency.code == next.currency.code &&
          prev.system == next.system &&
          prev.showCode == next.showCode) {
        return;
      }
      markChanged([WidgetSource.format]);
    });
    // Labels follow the app language.
    _localeSub = ref.listen(localeProvider, (prev, next) {
      if (prev != null && prev != next) markChanged([WidgetSource.format]);
    });
    // Theme family or mode changed: re-tint. Listened here, not pushed from
    // SettingsNotifier, because this service already depends on settings
    // (formatter) and settings reading it back is a provider cycle. Debounced:
    // the Theme sheet is built for tapping through families back to back.
    _themeSub = ref.listen<Object?>(
      settingsProvider.select((s) => (s.valueOrNull?.themeMode, s.valueOrNull?.themeVariant)),
      (prev, next) {
        if (prev == null || prev == next) return;
        _themeDebounce?.cancel();
        _themeDebounce = Timer(const Duration(milliseconds: 800), () {
          syncAll().catchError((Object e) {
            debugPrint('Kuber: widget sync after theme change failed: $e');
          });
        });
      },
    );
  }

  void dispose() {
    _debouncer.dispose();
    for (final s in _subs) {
      s.cancel();
    }
    _subs.clear();
    _fmtSub?.close();
    _localeSub?.close();
    _themeSub?.close();
    _themeDebounce?.cancel();
  }

  // ---- run ----------------------------------------------------------------------

  /// Runs one pass at a time; kinds that arrive meanwhile are queued for the
  /// next pass instead of overlapping (overlapping runs double the work).
  Future<void> _runKinds(Set<WidgetKind> kinds, {bool theme = false}) {
    _queued.addAll(kinds);
    final running = _running;
    if (running != null) return running;
    final done = () async {
      try {
        var first = theme;
        while (_queued.isNotEmpty) {
          final batch = Set<WidgetKind>.of(_queued);
          _queued.clear();
          await _syncKinds(batch, theme: first);
          first = false;
        }
      } finally {
        _running = null;
      }
    }();
    _running = done;
    return done;
  }

  Future<void> _syncKinds(Set<WidgetKind> kinds, {bool theme = false}) async {
    if (theme) {
      try {
        await _syncTheme(broadcast: false);
      } catch (_) {}
    }
    try {
      await _syncShared();
    } catch (_) {}

    // Shared inputs, loaded once for this pass and only when a kind needs them.
    final needTxns = kinds.any((k) => const {
          WidgetKind.net, WidgetKind.trends, WidgetKind.recent,
          WidgetKind.donut, WidgetKind.budget, WidgetKind.today,
          WidgetKind.calendar, WidgetKind.ledger,
        }.contains(k));
    final needCats = kinds.any((k) =>
        const {WidgetKind.recent, WidgetKind.donut, WidgetKind.budget}.contains(k));
    final needAccounts = kinds.any(
        (k) => const {WidgetKind.events, WidgetKind.recent, WidgetKind.account}.contains(k));

    List<Transaction> txns = const [];
    Map<String, Category> cats = const {};
    List<Account> accounts = const [];
    if (needTxns) {
      try {
        // The app's in-memory list: a second full-table query would cost
        // ~10 ms of deserialisation. `.future` awaits a fresh load if the list
        // was just invalidated, so it is never stale.
        txns = await ref.read(transactionListProvider.future);
      } catch (_) {
        try {
          txns = await _isar.transactions.where().findAll();
        } catch (_) {}
      }
    }
    if (needCats) {
      try {
        cats = {for (final c in await _isar.categorys.where().findAll()) c.id.toString(): c};
      } catch (_) {}
    }
    if (needAccounts) {
      try {
        accounts = await _isar.accounts.where().findAll();
      } catch (_) {}
    }

    final now = DateTime.now();
    Map<String, double>? byCat;
    Map<String, dynamic>? seriesCache;
    Map<String, dynamic> series() => seriesCache ??= WidgetPayloads.series(txns, now);
    Map<String, double> monthByCat() => byCat ??= WidgetPayloads.monthSpendByCategory(txns, now);

    // Each kind is isolated: a failure shows "Can't load" on that widget only.
    final tasks = <WidgetKind, Future<void> Function()>{
      // Net, Trends, Today and the calendar all read the per-day series natively.
      WidgetKind.net: () async => _put(_seriesKinds, 'wseries', series()),
      WidgetKind.trends: () async => _put(_seriesKinds, 'wseries', series()),
      WidgetKind.calendar: () async => _put(_seriesKinds, 'wseries', series()),
      WidgetKind.today: () async {
        _put(_seriesKinds, 'wseries', series());
        final budgets = await _isar.budgets.where().findAll();
        _put(WidgetKind.today, 'today_budget',
            WidgetPayloads.todayBudget(txns, budgets, _fmt, now));
      },
      WidgetKind.ledger: () async {
        final ledgers = await _isar.ledgers.where().findAll();
        _put(WidgetKind.ledger, 'lent_borrowed',
            WidgetPayloads.ledger(ledgers, txns, _fmt, now));
      },
      WidgetKind.account: () => _syncAccounts(accounts, now),
      WidgetKind.sms: () => _syncSms(now),
      WidgetKind.events: () => _syncEvents(accounts, now),
      WidgetKind.recent: () async => _put(
          WidgetKind.recent,
          'recent_transactions',
          WidgetPayloads.recent(
            txns, cats,
            {for (final a in accounts) a.id.toString(): a.name},
            _fmt, now,
            expenseLabel: _l10n.wdgExpense,
            incomeLabel: _l10n.wdgIncome,
            fallbackColor: _fallbackColor,
          )),
      WidgetKind.donut: () async => _put(
          WidgetKind.donut,
          'category_donut',
          WidgetPayloads.donut(monthByCat(), cats, _fmt, now,
              monthName: _monthName(now),
              otherLabel: _l10n.wdgOther,
              fallbackName: _l10n.wdgOther,
              fallbackColor: _fallbackColor)),
      WidgetKind.budget: () async {
        final budgets = await _isar.budgets.where().findAll();
        _put(
            WidgetKind.budget,
            'budget_status',
            WidgetPayloads.budgets(budgets, monthByCat(), cats, _fmt, now,
                monthName: _monthName(now), fallbackName: _l10n.wdgNameBudget));
      },
      WidgetKind.notes: () async {
        final notes = await _isar.kuberNotes.where().findAll();
        _put(
            WidgetKind.notes,
            'notes',
            WidgetPayloads.notes(notes, now,
                untitled: _l10n.wdgUntitled, preview: notePreview));
      },
    };

    final changed = <WidgetKind>{};
    for (final kind in kinds) {
      final run = tasks[kind];
      if (run == null) continue;
      try {
        await run();
      } catch (e, s) {
        debugPrint('Kuber: widget sync of ${kind.id} failed: $e\n$s');
        _putError(kind);
      }
    }
    changed.addAll(_changedKinds);
    _changedKinds.clear();
    for (final kind in changed) {
      for (final p in kind.providers) {
        await HomeWidgetBridge.update(p);
      }
    }
  }

  // ---- saving -------------------------------------------------------------------

  static const _seriesKinds = [
    WidgetKind.net,
    WidgetKind.trends,
    WidgetKind.today,
    WidgetKind.calendar,
  ];

  final Map<String, String> _lastPayload = {};
  final Set<WidgetKind> _changedKinds = {};

  /// Writes [data] under [key] unless it equals what was last written (ignoring
  /// the timestamp), and remembers that [kind] (a kind or a list) must be redrawn.
  void _put(Object kind, String key, Map<String, dynamic> data) {
    final cmp = jsonEncode({...data}..remove('updatedMillis'));
    if (_lastPayload[key] == cmp) return;
    _lastPayload[key] = cmp;
    if (kind is WidgetKind) {
      _changedKinds.add(kind);
    } else {
      _changedKinds.addAll(kind as List<WidgetKind>);
    }
    unawaited(HomeWidgetBridge.save(key, jsonEncode(data)));
  }

  void _putError(WidgetKind kind) {
    final key = _dataKey(kind);
    _lastPayload.remove(key);
    _changedKinds.add(kind);
    unawaited(HomeWidgetBridge.save(
        key,
        jsonEncode({
          'state': 'error',
          'updatedMillis': DateTime.now().millisecondsSinceEpoch,
        })));
  }

  String _dataKey(WidgetKind kind) => switch (kind) {
        WidgetKind.net || WidgetKind.trends || WidgetKind.today || WidgetKind.calendar => 'wseries',
        WidgetKind.account => 'acct_index',
        _ => kind.id,
      };

  // ---- shared blobs: theme, labels, money format ---------------------------------

  Future<void> _syncTheme({required bool broadcast}) async {
    await HomeWidgetBridge.save('theme_family', _activeVariant.name);
    await HomeWidgetBridge.save('theme_scheme', jsonEncode(WidgetPayloads.themeScheme(_activeVariant)));
    if (!broadcast) return;
    for (final kind in WidgetKind.values) {
      for (final p in kind.providers) {
        await HomeWidgetBridge.update(p);
      }
    }
  }

  Future<void> _syncShared() async {
    final locale = AppLocale.current.toLanguageTag();
    final meta = WidgetPayloads.meta(_fmt, locale: locale);
    final strings = widgetStrings(_l10n);
    final cmp = jsonEncode([meta, strings]);
    if (_lastPayload['wmeta'] == cmp) return;
    _lastPayload['wmeta'] = cmp;
    await HomeWidgetBridge.save('wmeta', jsonEncode(meta));
    await HomeWidgetBridge.save('wstr', jsonEncode(strings));
    // Labels, mask or number format changed: every kind redraws.
    _changedKinds.addAll(WidgetKind.values);
  }

  /// The labels native widgets draw. Keys are the ARB keys; native falls back
  /// to English `res/values/strings.xml` until the first sync.
  @visibleForTesting
  static Map<String, String> widgetStrings(AppLocalizations l) => {
        'add': l.wdgAdd,
        'viewAll': l.wdgViewAll,
        'tryAgain': l.wdgTryAgain,
        'cantLoadLong': l.wdgCantLoadLong,
        'cantLoad': l.wdgCantLoad,
        'income': l.wdgIncome,
        'expense': l.wdgExpense,
        'today': l.wdgToday,
        'yesterday': l.wdgYesterday,
        'netTitle': l.wdgNetTitle('{month}'),
        'netWeek': l.wdgNetWeek,
        'netEmpty': l.wdgNetEmpty,
        'acctTitle': l.wdgAcctTitle,
        'acctRemoved': l.wdgAcctRemoved,
        'pickOne': l.wdgPickOne,
        'creditCard': l.wdgCreditCard,
        'owedLimit': l.wdgOwedLimit('{amount}'),
        'smsToReview': l.wdgSmsToReview('{n}'),
        'smsBank': l.wdgSmsBank,
        'smsCaughtUp': l.wdgSmsCaughtUp,
        'smsNone': l.wdgSmsNone,
        'eventsTitle': l.wdgEventsTitle,
        'eventsShort': l.wdgEventsShort,
        'more': l.wdgMore('{n}'),
        'eventsEmpty': l.wdgEventsEmpty,
        'addReminder': l.wdgAddReminder,
        'recentTitle': l.wdgRecentTitle,
        'recentEmpty': l.wdgRecentEmpty,
        'addTxn': l.wdgAddTxn,
        'trendTitle': l.wdgTrendTitle,
        'trendShort': l.wdgTrendShort,
        'last7': l.wdgLast7,
        'last4w': l.wdgLast4w,
        'last6m': l.wdgLast6m,
        'trendEmpty': l.wdgTrendEmpty,
        'donutTitle': l.wdgDonutTitle('{month}'),
        'donutEmpty': l.wdgDonutEmpty,
        'budgetTitle': l.wdgBudgetTitle('{month}'),
        'budgetEmpty': l.wdgBudgetEmpty,
        'addBudget': l.wdgAddBudget,
        'notesTitle': l.wdgNotesTitle,
        'addNote': l.wdgAddNote,
        'viewAllNotes': l.wdgViewAllNotes,
        'notesEmpty': l.wdgNotesEmpty,
        'qaAdd': l.wdgQaAdd,
        'qaVoice': l.wdgQaVoice,
        'qaRecurring': l.wdgQaRecurring,
        'qaLoan': l.wdgQaLoan,
        'qaInvest': l.wdgQaInvest,
        'qaLend': l.wdgQaLend,
        'qaAsk': l.wdgQaAsk,
        'qaCalc': l.wdgQaCalc,
        'qaNotes': l.wdgQaNotes,
        'qaSms': l.wdgQaSms,
        'askHint': l.wdgAskHint,
        'todayTitle': l.wdgTodayTitle,
        'todayNothing': l.wdgTodayNothing,
        'todayWeek': l.wdgTodayWeek('{amount}'),
        'todayLeft': l.wdgTodayLeft('{amount}'),
        'ledgerTitle': l.wdgNameLedger,
        'ledgerGet': l.wdgLedgerGet,
        'ledgerOwe': l.wdgLedgerOwe,
        'ledgerNext': l.wdgLedgerNext('{name}'),
        'ledgerEmpty': l.wdgLedgerEmpty,
        'calLess': l.wdgCalLess,
        'calMore': l.wdgCalMore,
        'calEmpty': l.wdgCalEmpty,
        'nameVoice': l.wdgNameVoice,
        'nameQadd': l.wdgNameQadd,
      };

  String _monthName(DateTime now) {
    try {
      return DateFormat('MMMM', AppLocale.current.toLanguageTag()).format(now);
    } catch (_) {
      return DateFormat('MMMM').format(now);
    }
  }

  // ---- per-kind work that needs Isar ---------------------------------------------

  Future<void> _syncAccounts(List<Account> accounts, DateTime now) async {
    final balances = await ref.read(accountBalancesProvider.future);
    final l = _l10n;
    final ids = <String>[];
    for (final a in accounts) {
      if (a.isDisabled) continue;
      ids.add(a.id.toString());
      final bal = (balances[a.id] ?? 0).toDouble();
      final typeLabel = a.isCreditCard
          ? l.wdgCreditCard
          : (a.isOverdraft
              ? l.accountTypeOverdraft
              : (a.type == 'cash' ? l.accountTypeCash : l.accountTypeBank));
      _put(WidgetKind.account, 'acct_${a.id}',
          WidgetPayloads.account(a, bal, _fmt, typeLabel: typeLabel, now: now));
    }
    // The index tells native which ids still exist ("This account was removed").
    _put(WidgetKind.account, 'acct_index', {
      'ids': ids,
      'updatedMillis': now.millisecondsSinceEpoch,
    });
  }

  Future<void> _syncSms(DateTime now) async {
    final count = await SmsImportRepository(_isar).countUnreviewed();
    _put(WidgetKind.sms, 'sms_badge', WidgetPayloads.sms(count, now));
  }

  Future<void> _syncEvents(List<Account> accounts, DateTime now) async {
    final events = await UpcomingEventsAggregator(_isar).getUpcomingEvents(
      window: const Duration(days: 30),
      accounts: accounts,
    );
    _put(WidgetKind.events, 'upcoming_events', WidgetPayloads.events(events, _fmt, now));
  }

  /// Plain text of a note's Quill ops, first 60 chars.
  @visibleForTesting
  static String notePreview(String content) {
    try {
      final ops = jsonDecode(content);
      if (ops is List) {
        final buf = StringBuffer();
        for (final op in ops) {
          if (op is Map && op['insert'] is String) buf.write(op['insert']);
        }
        final text = buf.toString().replaceAll('\n', ' ').trim();
        return text.length > 60 ? '${text.substring(0, 60)}…' : text;
      }
    } catch (_) {}
    return '';
  }
}

/// Access point for the widget sync service.
final widgetSyncServiceProvider = Provider<WidgetSyncService>((ref) {
  final s = WidgetSyncService(ref);
  ref.onDispose(s.dispose);
  return s;
});
