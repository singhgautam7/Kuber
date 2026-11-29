import 'dart:async';
import 'dart:convert';

/// The sixteen home-screen widget designs (v7.1.0). One kind can be
/// rendered by more than one native provider: the retired 7.0 providers stay
/// registered and render the new designs, so an update for a kind reaches every
/// provider in [providers].
enum WidgetKind {
  net('monthly_net', ['MonthlyNetWidgetProvider']),
  account('account_balance', ['AccountBalanceWidgetProvider']),
  sms('sms_badge', ['SmsImportBadgeWidgetProvider']),
  events('upcoming_events', ['UpcomingEventsWidgetProvider']),
  recent('recent_transactions', ['RecentTransactionsWidgetProvider']),
  quick('quick_actions', [
    'QuickActionsV2WidgetProvider',
    'QuickActionsWidgetProvider',
    'QuickActionsExtendedWidgetProvider',
  ]),
  trends('trends', ['ChartWithRangeWidgetProvider', 'ChartCompactWidgetProvider']),
  donut('category_donut', ['CategoryDonutWidgetProvider']),
  budget('budget_status', ['BudgetStatusWidgetProvider']),
  notes('notes', ['NotesWidgetProvider']),
  ask('ask_kuber', ['AskKuberWidgetProvider']),
  voice('voice_add', ['VoiceAddWidgetProvider']),
  quickAdd('quick_add', ['QuickAddWidgetProvider']),

  /// Reads the per-day series natively, so it also redraws at midnight.
  today('today_spending', ['TodaySpendingWidgetProvider']),
  ledger('lent_borrowed', ['LedgerWidgetProvider']),

  /// Reads the per-day series natively, so it also redraws at midnight.
  calendar('spending_calendar', ['SpendingCalendarWidgetProvider']);

  const WidgetKind(this.id, this.providers);

  /// Stable id, shared with the native `WidgetKind` registry.
  final String id;
  final List<String> providers;
}

/// What a change can come from. Each source maps to the widget kinds whose data
/// it feeds, so a note edit redraws only Notes and a transaction redraws only
/// the money widgets.
enum WidgetSource {
  transactions,
  accounts,
  budgets,
  categories,
  notes,
  sms,

  /// Reminders, loans, investments, recurring rules, ledger entries.
  schedule,

  /// Ledger entries (Lent and borrowed); their payments are transactions.
  ledger,

  /// Currency, number format.
  format,
}

const Map<WidgetSource, Set<WidgetKind>> kWidgetAffected = {
  WidgetSource.transactions: {
    WidgetKind.net,
    WidgetKind.account,
    WidgetKind.recent,
    WidgetKind.trends,
    WidgetKind.donut,
    WidgetKind.budget,
    WidgetKind.today,
    WidgetKind.calendar,
    WidgetKind.ledger,
  },
  WidgetSource.accounts: {WidgetKind.account, WidgetKind.recent, WidgetKind.events},
  WidgetSource.budgets: {WidgetKind.budget, WidgetKind.today},
  WidgetSource.categories: {WidgetKind.recent, WidgetKind.donut, WidgetKind.budget},
  WidgetSource.notes: {WidgetKind.notes},
  WidgetSource.sms: {WidgetKind.sms},
  WidgetSource.schedule: {WidgetKind.events},
  WidgetSource.ledger: {WidgetKind.ledger},
  WidgetSource.format: {
    WidgetKind.net,
    WidgetKind.account,
    WidgetKind.events,
    WidgetKind.recent,
    WidgetKind.trends,
    WidgetKind.donut,
    WidgetKind.budget,
    WidgetKind.today,
    WidgetKind.ledger,
    WidgetKind.calendar,
  },
};

/// Union of the kinds a set of changed sources affects.
Set<WidgetKind> affectedKinds(Iterable<WidgetSource> sources) => {
      for (final s in sources) ...?kWidgetAffected[s],
    };

/// Collects changes and fires once, [delay] after the last one, with every kind
/// that was marked meanwhile (debounce + batch). Never fires when nothing is
/// pending; [flush] fires now (pause sync).
class WidgetSyncDebouncer {
  WidgetSyncDebouncer({
    required this.onFire,
    this.delay = const Duration(seconds: 1),
  });

  final void Function(Set<WidgetKind> kinds) onFire;
  final Duration delay;
  final Set<WidgetKind> _pending = {};
  Timer? _timer;

  bool get hasPending => _pending.isNotEmpty;

  void mark(Iterable<WidgetKind> kinds) {
    _pending.addAll(kinds);
    _timer?.cancel();
    _timer = Timer(delay, flush);
  }

  void flush() {
    _timer?.cancel();
    _timer = null;
    if (_pending.isEmpty) return;
    final batch = Set<WidgetKind>.of(_pending);
    _pending.clear();
    onFire(batch);
  }

  void dispose() {
    _timer?.cancel();
    _pending.clear();
  }
}

/// How a widget draws its colours (handoff Part F).
enum WidgetColorMode {
  app,
  wallpaper,
  light,
  dark;

  static WidgetColorMode parse(String? v) => WidgetColorMode.values
      .firstWhere((m) => m.name == v, orElse: () => WidgetColorMode.app);
}

/// Per-widget options stored natively under `wcfg_<widgetId>` (same JSON shape
/// on the Kotlin side, `WidgetConfig`). Everything beyond colours, background
/// and hide-amounts is widget specific and optional.
class WidgetOptions {
  const WidgetOptions({
    this.mode = WidgetColorMode.app,
    this.opacity = 100,
    this.hide = false,
    this.period = 'month',
    this.accountId,
    this.range = '7D',
    this.buttons = kDefaultQuickButtons,
  });

  final WidgetColorMode mode;

  /// Background opacity, 0 to 100 in steps of 10.
  final int opacity;
  final bool hide;

  /// Monthly net: `month` or `week`.
  final String period;

  /// Account balance: the Isar id, as a string.
  final String? accountId;

  /// Trends: the range to start on (`7D`, `4W`, `6M`).
  final String range;

  /// Quick actions: button ids in order, up to [kMaxQuickButtons].
  final List<String> buttons;

  WidgetOptions copyWith({
    WidgetColorMode? mode,
    int? opacity,
    bool? hide,
    String? period,
    String? accountId,
    String? range,
    List<String>? buttons,
  }) =>
      WidgetOptions(
        mode: mode ?? this.mode,
        opacity: opacity ?? this.opacity,
        hide: hide ?? this.hide,
        period: period ?? this.period,
        accountId: accountId ?? this.accountId,
        range: range ?? this.range,
        buttons: buttons ?? this.buttons,
      );

  Map<String, dynamic> toJson() => {
        'mode': mode.name,
        'opacity': opacity,
        'hide': hide,
        'period': period,
        if (accountId != null) 'accountId': accountId,
        'range': range,
        'buttons': buttons,
      };

  String encode() => jsonEncode(toJson());

  factory WidgetOptions.fromJson(Map<String, dynamic>? j) {
    if (j == null) return const WidgetOptions();
    final op = (j['opacity'] as num?)?.round() ?? 100;
    final btn = (j['buttons'] as List?)?.whereType<String>().toList();
    return WidgetOptions(
      mode: WidgetColorMode.parse(j['mode'] as String?),
      opacity: (op.clamp(0, 100) ~/ 10) * 10,
      hide: j['hide'] == true,
      period: j['period'] == 'week' ? 'week' : 'month',
      accountId: j['accountId']?.toString(),
      range: const ['7D', '4W', '6M'].contains(j['range']) ? j['range'] as String : '7D',
      buttons: (btn == null || btn.isEmpty)
          ? kDefaultQuickButtons
          : btn.where(kQuickButtonIds.contains).take(kMaxQuickButtons).toList(),
    );
  }

  factory WidgetOptions.decode(String? raw) {
    if (raw == null || raw.isEmpty) return const WidgetOptions();
    try {
      return WidgetOptions.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const WidgetOptions();
    }
  }

  /// Options of a retired 7.0 widget, so a placed instance looks and behaves
  /// like the design that replaced it (handoff Part F, "Retired designs").
  /// Native `WidgetConfig.migrate` applies the same table.
  static WidgetOptions migrateRetired(String provider) {
    switch (provider) {
      case 'ChartCompactWidgetProvider':
        return const WidgetOptions(range: '7D');
      case 'QuickActionsWidgetProvider':
        return const WidgetOptions(buttons: ['add', 'recurring', 'ask', 'sms']);
      case 'QuickActionsExtendedWidgetProvider':
        return const WidgetOptions(buttons: [
          'add', 'recurring', 'loan', 'invest', 'lend', 'ask', 'calc', 'notes',
        ]);
    }
    return const WidgetOptions();
  }
}

const int kMaxQuickButtons = 8;

/// The buttons Quick actions can show, in the order of the settings list.
const List<String> kQuickButtonIds = [
  'add', 'voice', 'recurring', 'loan', 'invest', 'lend', 'ask', 'calc', 'notes', 'sms',
];

const List<String> kDefaultQuickButtons = [
  'add', 'voice', 'recurring', 'loan', 'invest', 'lend', 'ask', 'calc',
];
