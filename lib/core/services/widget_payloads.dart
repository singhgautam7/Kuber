import '../../features/accounts/data/account.dart';
import '../../features/budgets/data/budget.dart';
import '../../features/categories/data/category.dart';
import '../../features/ledger/data/ledger.dart';
import '../../features/ledger/utils/ledger_calculations.dart' as ledger_calc;
import '../../features/notes/data/kuber_note.dart';
import '../../features/settings/providers/settings_provider.dart' show NumberSystem;
import '../../features/transactions/data/transaction.dart';
import '../../features/transactions/helpers/transaction_display.dart';
import '../../features/upcoming_events/engine/event_aggregator.dart';
import '../theme/app_theme.dart';
import 'dart:ui' show Brightness, Color;
import '../utils/formatters.dart';

/// Pure builders for the JSON each native widget reads (v7.1.0). No Isar, no
/// Riverpod, no platform channel: everything comes in as arguments so the
/// payloads can be tested. Amounts are formatted here with the app's formatter
/// (currency + number format); native shows them as given, or swaps them for the
/// mask when the widget hides amounts.
class WidgetPayloads {
  const WidgetPayloads._();

  /// Days of per-day totals kept for the series (covers a month, 4 weeks, 7 days).
  static const seriesDays = 62;
  static const seriesMonths = 6;

  /// Whole days since the epoch for the local calendar date of [d]. Both sides
  /// (Dart here, Kotlin `LocalDate.toEpochDay`) use the same definition.
  static int epochDay(DateTime d) =>
      DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000;

  static String hex(int argb) =>
      '#${(argb & 0xFFFFFFFF).toRadixString(16).padLeft(8, '0')}';

  static bool spendable(Transaction t) => !t.isTransfer && !t.isBalanceAdjustment;

  // ---- shared blobs -----------------------------------------------------------

  /// The colour roles of the active Kuber family in light and dark, opaque, for
  /// native widgets in "App accent" mode (which follows the system light/dark).
  static Map<String, dynamic> themeScheme(ThemeVariant v) {
    Map<String, String> one(Brightness b) {
      final t = KuberTokens.of(v, b);
      final cs = AppTheme.schemeOf(v, b);
      final base = t.surfaceCard;
      Color over(Color c) => Color.alphaBlend(c, base);
      return {
        'surface': hex(base.toARGB32()),
        'container': hex(over(t.surfaceMuted).toARGB32()),
        'onSurface': hex(over(t.textPrimary).toARGB32()),
        'onVariant': hex(over(t.textSecondary).toARGB32()),
        'primary': hex(t.primary.toARGB32()),
        'onPrimary': hex(t.onPrimary.toARGB32()),
        'primaryContainer': hex(over(t.primarySubtle).toARGB32()),
        'onPrimaryContainer': hex(t.primaryText.toARGB32()),
        'outline': hex(over(t.border).toARGB32()),
        'income': hex(t.income.toARGB32()),
        'expense': hex(t.expense.toARGB32()),
        'warning': hex(t.warning.toARGB32()),
        'secondaryContainer': hex(over(cs.secondaryContainer).toARGB32()),
        'onSecondaryContainer': hex(cs.onSecondaryContainer.toARGB32()),
      };
    }

    return {'light': one(Brightness.light), 'dark': one(Brightness.dark)};
  }

  /// How native formats an amount itself (net and Trends are computed natively
  /// from the series so they roll over at midnight without Flutter) and the
  /// mask that replaces amounts on a widget with Hide amounts on.
  static Map<String, dynamic> meta(AppFormatter f, {required String locale}) {
    final after = !f.showCode && f.currency.after;
    return {
      'sym': f.symbol,
      'after': after,
      'spaced': f.showCode ? true : f.currency.spaced,
      'dec': f.currency.decimals,
      'indian': f.system == NumberSystem.indian,
      'masked': after ? '•••• ${f.symbol}' : '${f.symbol} ••••',
      'locale': locale,
    };
  }

  // ---- series (Monthly net, Trends; Today and Calendar later) -----------------

  /// Per-day expense / income / count for the last [seriesDays] days and the
  /// last [seriesMonths] months. Net and Trends are derived from it natively.
  static Map<String, dynamic> series(List<Transaction> txns, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final anchor = epochDay(today);
    final oldest = DateTime(now.year, now.month - (seriesMonths - 1));
    final cutDay = today.subtract(const Duration(days: seriesDays - 1));
    final cutoff = oldest.isBefore(cutDay) ? oldest : cutDay;
    final dExp = List<double>.filled(seriesDays, 0);
    final dInc = List<double>.filled(seriesDays, 0);
    final dN = List<int>.filled(seriesDays, 0);
    final mExp = List<double>.filled(seriesMonths, 0);
    final mInc = List<double>.filled(seriesMonths, 0);
    final mN = List<int>.filled(seriesMonths, 0);
    final monthAnchor = now.year * 12 + (now.month - 1);
    for (final t in txns) {
      final at = t.createdAt;
      if (at.isBefore(cutoff) || !spendable(t)) continue;
      final amt = t.spendAmount;
      final income = t.type == 'income';
      final di = seriesDays - 1 - (anchor - epochDay(at));
      if (di >= 0 && di < seriesDays) {
        if (income) {
          dInc[di] += amt;
        } else {
          dExp[di] += amt;
        }
        dN[di]++;
      }
      final mi = seriesMonths - 1 - (monthAnchor - (at.year * 12 + (at.month - 1)));
      if (mi >= 0 && mi < seriesMonths) {
        if (income) {
          mInc[mi] += amt;
        } else {
          mExp[mi] += amt;
        }
        mN[mi]++;
      }
    }
    return {
      'anchor': anchor,
      'dExp': dExp,
      'dInc': dInc,
      'dN': dN,
      'mAnchor': monthAnchor,
      'mExp': mExp,
      'mInc': mInc,
      'mN': mN,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- accounts ---------------------------------------------------------------

  static Map<String, dynamic> account(
    Account a,
    double balance,
    AppFormatter f, {
    required String typeLabel,
    required DateTime now,
  }) {
    final liability = a.isLiability;
    return {
      'name': a.name,
      'balanceS': f.formatCurrency(balance.abs()),
      'neg': balance < 0,
      'last4': a.last4Digits ?? '',
      'kind': a.isCreditCard ? 'credit' : (a.isOverdraft ? 'overdraft' : 'account'),
      'typeS': typeLabel,
      'limitS': liability && a.creditLimit != null ? f.formatCurrency(a.creditLimit!) : '',
      'color': a.colorValue == null ? '' : hex(a.colorValue!),
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- SMS badge --------------------------------------------------------------

  static Map<String, dynamic> sms(int count, DateTime now) =>
      {'count': count, 'updatedMillis': now.millisecondsSinceEpoch};

  // ---- upcoming events --------------------------------------------------------

  static String eventPath(UpcomingEvent e) => switch (e.sourceType) {
        'reminder' => 'more/reminders?open=${e.sourceId}',
        'emi' => 'more/loans',
        'sip' => 'more/investments',
        'recurring' => 'more/recurring',
        'ledger' => 'more/ledger',
        'creditCard' => 'more/accounts',
        _ => 'more/upcoming-events',
      };

  /// Up to [limit] events, soonest first. Native shows the day label from
  /// `day`, so "Today" stays right after midnight and past dates drop off.
  static Map<String, dynamic> events(
    List<UpcomingEvent> events,
    AppFormatter f,
    DateTime now, {
    int limit = 8,
  }) {
    final sorted = [...events]..sort((a, b) => a.date.compareTo(b.date));
    final list = [
      for (final e in sorted.take(limit))
        {
          'day': epochDay(e.date),
          'title': e.title,
          'amountS': e.amount == null ? '' : f.formatCurrency((e.amount ?? 0).abs()),
          'sign': e.amount == null ? '' : ((e.amount ?? 0) >= 0 ? 'income' : 'expense'),
          'type': e.sourceType,
          'path': eventPath(e),
        },
    ];
    return {
      'state': list.isEmpty ? 'empty' : 'populated',
      'total': events.length,
      'events': list,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- recent transactions ----------------------------------------------------

  /// The latest [limit] transactions (transfers excluded, as before). Names go
  /// through the optional-name fallback, so a nameless row shows its category.
  static Map<String, dynamic> recent(
    List<Transaction> txns,
    Map<String, Category> cats,
    Map<String, String> accountNames,
    AppFormatter f,
    DateTime now, {
    required String expenseLabel,
    required String incomeLabel,
    required int fallbackColor,
    int limit = 8,
  }) {
    final sorted = txns.where((t) => !t.isTransfer).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final list = [
      for (final t in sorted.take(limit))
        {
          'name': txnDisplayName(
            t,
            categoryName: cats[t.categoryId]?.name,
            fromAccountName: accountNames[t.accountId],
            expenseLabel: expenseLabel,
            incomeLabel: incomeLabel,
          ),
          'account': accountNames[t.accountId] ?? '',
          'amountS': f.formatCurrency(t.amount.abs()),
          'sign': t.type == 'income' ? 'income' : 'expense',
          'color': hex(cats[t.categoryId]?.colorValue ?? fallbackColor),
          'day': epochDay(t.createdAt),
          'path': 'history',
        },
    ];
    return {
      'state': list.isEmpty ? 'empty' : 'populated',
      'txns': list,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- month by category (Donut, Budget) --------------------------------------

  /// This month's expense per category id, one pass.
  static Map<String, double> monthSpendByCategory(List<Transaction> txns, DateTime now) {
    final start = DateTime(now.year, now.month);
    final out = <String, double>{};
    for (final t in txns) {
      if (t.type == 'expense' && spendable(t) && !t.createdAt.isBefore(start)) {
        out[t.categoryId] = (out[t.categoryId] ?? 0) + t.spendAmount;
      }
    }
    return out;
  }

  static String periodKey(DateTime now) =>
      '${now.year}-${now.month.toString().padLeft(2, '0')}';

  static Map<String, dynamic> donut(
    Map<String, double> byCat,
    Map<String, Category> cats,
    AppFormatter f,
    DateTime now, {
    required String monthName,
    required String otherLabel,
    required String fallbackName,
    required int fallbackColor,
  }) {
    final total = byCat.values.fold(0.0, (s, v) => s + v);
    final sorted = byCat.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final top = sorted.take(3).toList();
    final rows = <Map<String, dynamic>>[
      for (final e in top)
        {
          'name': cats[e.key]?.name ?? fallbackName,
          'valueS': f.formatCurrency(e.value),
          'pct': total == 0 ? 0 : (e.value / total * 100).round(),
          'frac': total == 0 ? 0.0 : e.value / total,
          'color': hex(cats[e.key]?.colorValue ?? fallbackColor),
        },
    ];
    final rest = total - top.fold(0.0, (s, e) => s + e.value);
    if (rest > 0.005) {
      rows.add({
        'name': otherLabel,
        'valueS': f.formatCurrency(rest),
        'pct': (rest / total * 100).round(),
        'frac': rest / total,
        'color': '',
      });
    }
    return {
      'state': total == 0 ? 'empty' : 'populated',
      'period': periodKey(now),
      'monthName': monthName,
      'totalS': f.formatCurrency(total),
      'totalCompactS': f.formatCompactCurrency(total),
      'cats': rows,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- budgets ----------------------------------------------------------------

  static Map<String, dynamic> budgets(
    List<Budget> budgets,
    Map<String, double> byCat,
    Map<String, Category> cats,
    AppFormatter f,
    DateTime now, {
    required String monthName,
    required String fallbackName,
    int limit = 6,
  }) {
    final rows = <Map<String, dynamic>>[];
    for (final b in budgets.take(limit)) {
      final spent = byCat[b.categoryId] ?? 0;
      final pct = b.amount <= 0 ? 0 : (spent / b.amount * 100).round();
      rows.add({
        'name': cats[b.categoryId]?.name ?? fallbackName,
        'spentS': f.formatCurrency(spent),
        'limitS': f.formatCurrency(b.amount),
        'pct': pct,
        'status': pct >= 100 ? 'over' : (pct >= 90 ? 'near' : 'normal'),
        'path': 'more/budgets',
      });
    }
    return {
      'state': rows.isEmpty ? 'empty' : 'populated',
      'period': periodKey(now),
      'monthName': monthName,
      'total': budgets.length,
      'budgets': rows,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- notes ------------------------------------------------------------------

  static Map<String, dynamic> notes(
    List<KuberNote> notes,
    DateTime now, {
    required String untitled,
    required String Function(String content) preview,
    int limit = 5,
  }) {
    final sorted = [...notes]..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final list = [
      for (final n in sorted.take(limit))
        {
          'title': n.title.trim().isEmpty ? untitled : n.title,
          'preview': preview(n.content),
          'path': 'notes/editor?id=${n.id}',
        },
    ];
    return {
      'state': list.isEmpty ? 'empty' : 'populated',
      'notes': list,
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }
  // ---- Today's spending: the weekly budget part ---------------------------------

  /// Monday of the week of [now], at midnight (budgets use Monday to Sunday).
  static DateTime weekStartOf(DateTime now) =>
      DateTime(now.year, now.month, now.day - (now.weekday - 1));

  /// What is left of the active weekly budgets this week, for the "left this
  /// week" line of Today's spending. Today and week totals come from the series
  /// natively; this is the only extra data. `weekStart` lets native ignore it
  /// once the week has turned (no Flutter at midnight). One pass over [txns].
  static Map<String, dynamic> todayBudget(
    List<Transaction> txns,
    List<Budget> budgets,
    AppFormatter f,
    DateTime now,
  ) {
    final weekly = budgets
        .where((b) => b.isActive && b.periodType == BudgetPeriodType.weekly && b.amount > 0)
        .toList();
    final start = weekStartOf(now);
    final weekStart = epochDay(start);
    if (weekly.isEmpty) {
      return {
        'state': 'empty',
        'weekStart': weekStart,
        'updatedMillis': now.millisecondsSinceEpoch,
      };
    }
    final cats = {for (final b in weekly) b.categoryId};
    final spentBy = <String, double>{};
    for (final t in txns) {
      if (t.type == 'expense' && !t.createdAt.isBefore(start) && cats.contains(t.categoryId) && spendable(t)) {
        spentBy[t.categoryId] = (spentBy[t.categoryId] ?? 0) + t.spendAmount;
      }
    }
    final limit = weekly.fold(0.0, (s, b) => s + b.amount);
    final spent = weekly.fold(0.0, (s, b) => s + (spentBy[b.categoryId] ?? 0));
    final left = (limit - spent).clamp(0.0, double.infinity);
    return {
      'state': 'populated',
      'weekStart': weekStart,
      'frac': (spent / limit).clamp(0.0, 1.0),
      'status': spent >= limit ? 'over' : (spent / limit >= 0.9 ? 'near' : 'normal'),
      'leftS': f.formatCurrency(left),
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }

  // ---- Lent and borrowed --------------------------------------------------------

  /// What you get back, what you owe and the next due, from the unsettled
  /// ledgers. [txns] is scanned once for ledger payments (rows with a
  /// `linkedRuleId`), so the per-ledger sums never touch the whole table.
  static Map<String, dynamic> ledger(
    List<Ledger> ledgers,
    List<Transaction> txns,
    AppFormatter f,
    DateTime now,
  ) {
    final open = ledgers.where((l) => !l.isSettled).toList();
    if (open.isEmpty) {
      return {'state': 'empty', 'updatedMillis': now.millisecondsSinceEpoch};
    }
    final linked = txns.where((t) => t.linkedRuleId != null).toList();
    final get = ledger_calc.totalToReceive(open, linked);
    final owe = ledger_calc.totalOwed(open, linked);
    Ledger? next;
    var nextLeft = 0.0;
    for (final l in open) {
      final due = l.expectedDate;
      if (due == null) continue;
      final left = ledger_calc.computeRemaining(l, linked);
      if (left <= 0) continue;
      if (next == null || due.isBefore(next.expectedDate!)) {
        next = l;
        nextLeft = left;
      }
    }
    return {
      'state': 'populated',
      'getS': f.formatCurrency(get),
      'oweS': f.formatCurrency(owe),
      'get': get,
      'owe': owe,
      if (next != null)
        'next': {
          'name': next.personName,
          'amountS': f.formatCurrency(nextLeft),
          'day': epochDay(next.expectedDate!),
        },
      'updatedMillis': now.millisecondsSinceEpoch,
    };
  }
}
