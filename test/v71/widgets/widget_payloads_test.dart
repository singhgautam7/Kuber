import 'package:flutter/material.dart' show Brightness;
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/widget_payloads.dart';
import 'package:kuber/core/theme/kuber_tokens.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/budgets/data/budget.dart';
import 'package:kuber/features/notes/data/kuber_note.dart';
import 'package:kuber/features/transactions/data/transaction.dart';

Transaction txn(String type, double amount, DateTime at,
    {String name = '', String cat = '1', String account = '10', bool transfer = false}) {
  return Transaction()
    ..name = name
    ..amount = amount
    ..type = type
    ..categoryId = cat
    ..accountId = account
    ..isTransfer = transfer
    ..createdAt = at
    ..updatedAt = at;
}

Category category(int id, String name, int color) => Category()
  ..id = id
  ..name = name
  ..icon = 'restaurant'
  ..colorValue = color;

void main() {
  final now = DateTime(2026, 11, 29, 14, 30);
  final f = AppFormatter();

  group('series', () {
    test('per-day totals by calendar day, transfers and adjustments excluded', () {
      final s = WidgetPayloads.series([
        txn('expense', 100, DateTime(2026, 11, 29, 9)),
        txn('expense', 50, DateTime(2026, 11, 29, 20)),
        txn('income', 1000, DateTime(2026, 11, 28)),
        txn('expense', 999, DateTime(2026, 11, 29), transfer: true),
      ], now);
      final dExp = (s['dExp'] as List).cast<double>();
      final dInc = (s['dInc'] as List).cast<double>();
      final dN = (s['dN'] as List).cast<int>();
      expect(dExp.length, WidgetPayloads.seriesDays);
      expect(dExp.last, 150);
      expect(dInc[dInc.length - 2], 1000);
      expect(dN.last, 2);
      expect(s['anchor'], WidgetPayloads.epochDay(now));
    });

    test('monthly buckets, empty data is all zeros', () {
      final s = WidgetPayloads.series([txn('expense', 80, DateTime(2026, 10, 3))], now);
      final mExp = (s['mExp'] as List).cast<double>();
      expect(mExp[mExp.length - 2], 80);
      final empty = WidgetPayloads.series(const [], now);
      expect((empty['dExp'] as List).every((v) => v == 0), isTrue);
    });

    test('epochDay matches the native definition (whole local days since 1970)', () {
      expect(WidgetPayloads.epochDay(DateTime(1970, 1, 1, 23, 59)), 0);
      expect(WidgetPayloads.epochDay(DateTime(1970, 1, 2)), 1);
    });
  });

  group('money meta', () {
    test('mask follows the symbol, ready for Hide amounts', () {
      final m = WidgetPayloads.meta(f, locale: 'en-IN');
      expect(m['masked'], '₹ ••••');
      expect(m['indian'], isTrue);
      expect(m['locale'], 'en-IN');
    });
  });

  group('recent transactions', () {
    final cats = {'1': category(1, 'Food', 0xFFC2612A)};
    Map<String, dynamic> build(List<Transaction> t) => WidgetPayloads.recent(
          t, cats, {'10': 'Cash'}, f, now,
          expenseLabel: 'Expense', incomeLabel: 'Income', fallbackColor: 0xFF3366FF);

    test('a nameless row shows its category, then Expense / Income when the category is gone', () {
      final out = build([
        txn('expense', 80, DateTime(2026, 11, 29, 12)),
        txn('expense', 90, DateTime(2026, 11, 29, 11), cat: '99'),
        txn('income', 500, DateTime(2026, 11, 29, 10), cat: '99'),
        txn('expense', 20, DateTime(2026, 11, 29, 9), name: 'Tea with Ravi'),
      ]);
      final names = [for (final r in out['txns'] as List) (r as Map)['name']];
      expect(names, ['Food', 'Expense', 'Income', 'Tea with Ravi']);
    });

    test('transfers are left out, newest first, empty state when nothing', () {
      final out = build([
        txn('expense', 1, DateTime(2026, 11, 28)),
        txn('expense', 2, DateTime(2026, 11, 29), transfer: true),
        txn('income', 3, DateTime(2026, 11, 29)),
      ]);
      final rows = (out['txns'] as List).cast<Map>();
      expect(rows.length, 2);
      expect(rows.first['sign'], 'income');
      expect(build(const [])['state'], 'empty');
    });

    test('amounts are formatted strings and the colour falls back', () {
      final out = build([txn('expense', 1500, DateTime(2026, 11, 29), cat: '99')]);
      final row = (out['txns'] as List).single as Map;
      expect(row['amountS'], f.formatCurrency(1500));
      expect(row['color'], '#ff3366ff');
    });
  });

  group('donut and budgets', () {
    final cats = {
      '1': category(1, 'Food', 0xFFC2612A),
      '2': category(2, 'Rent', 0xFF427CCF),
      '3': category(3, 'Fuel', 0xFF008B83),
      '4': category(4, 'Gym', 0xFF886BCC),
      '5': category(5, 'Misc', 0xFF123456),
    };

    test('top three plus Other, fractions sum to 1, empty when no spend', () {
      final by = WidgetPayloads.monthSpendByCategory([
        txn('expense', 400, DateTime(2026, 11, 2), cat: '1'),
        txn('expense', 300, DateTime(2026, 11, 3), cat: '2'),
        txn('expense', 200, DateTime(2026, 11, 4), cat: '3'),
        txn('expense', 60, DateTime(2026, 11, 5), cat: '4'),
        txn('expense', 40, DateTime(2026, 11, 6), cat: '5'),
        txn('expense', 999, DateTime(2026, 10, 30), cat: '1'),
      ], now);
      final d = WidgetPayloads.donut(by, cats, f, now,
          monthName: 'November', otherLabel: 'Other', fallbackName: 'Other', fallbackColor: 0xFF000000);
      final rows = (d['cats'] as List).cast<Map>();
      expect(rows.map((r) => r['name']), ['Food', 'Rent', 'Fuel', 'Other']);
      expect(rows.fold<double>(0, (s, r) => s + (r['frac'] as double)), closeTo(1, 1e-9));
      expect(rows.last['color'], '');
      final empty = WidgetPayloads.donut(const {}, cats, f, now,
          monthName: 'November', otherLabel: 'Other', fallbackName: 'Other', fallbackColor: 0);
      expect(empty['state'], 'empty');
    });

    test('budget status: normal, near at 90 %, over at 100 %', () {
      Budget b(String cat, double amount) => Budget()
        ..categoryId = cat
        ..amount = amount;
      final out = WidgetPayloads.budgets(
        [b('1', 1000), b('2', 1000), b('3', 1000)],
        {'1': 500, '2': 920, '3': 1100},
        cats, f, now,
        monthName: 'November', fallbackName: 'Budget');
      final s = [for (final r in (out['budgets'] as List).cast<Map>()) r['status']];
      expect(s, ['normal', 'near', 'over']);
      expect(WidgetPayloads.budgets(const [], const {}, cats, f, now,
          monthName: 'November', fallbackName: 'Budget')['state'], 'empty');
    });
  });

  group('notes and sms', () {
    test('newest note first, untitled fallback, empty state', () {
      KuberNote n(String title, DateTime at) => KuberNote()
        ..title = title
        ..content = '[]'
        ..createdAt = at
        ..updatedAt = at;
      final out = WidgetPayloads.notes(
        [n('Old', DateTime(2026, 11, 1)), n('', DateTime(2026, 11, 20))],
        now, untitled: 'Untitled note', preview: (_) => 'p');
      final titles = [for (final r in (out['notes'] as List).cast<Map>()) r['title']];
      expect(titles, ['Untitled note', 'Old']);
      expect(WidgetPayloads.notes(const [], now, untitled: 'u', preview: (_) => '')['state'], 'empty');
    });

    test('sms badge carries the count', () {
      expect(WidgetPayloads.sms(7, now)['count'], 7);
    });
  });

  group('theme scheme for App accent mode', () {
    test('every family gives opaque light and dark roles', () {
      for (final v in ThemeVariant.values) {
        final j = WidgetPayloads.themeScheme(v);
        for (final mode in ['light', 'dark']) {
          final roles = (j[mode] as Map).cast<String, String>();
          expect(roles.keys, containsAll(['surface', 'container', 'onSurface', 'onVariant', 'primary',
            'onPrimary', 'primaryContainer', 'onPrimaryContainer', 'outline', 'income', 'expense', 'warning',
            'secondaryContainer', 'onSecondaryContainer']));
          for (final c in roles.values) {
            expect(c, matches(RegExp(r'^#[0-9a-f]{8}$')));
          }
          expect(roles['surface']!.startsWith('#ff'), isTrue, reason: '$v $mode surface is opaque');
        }
      }
    });

    test('brightness changes the surface', () {
      final j = WidgetPayloads.themeScheme(ThemeVariant.signature);
      expect((j['light'] as Map)['surface'], isNot((j['dark'] as Map)['surface']));
      expect(Brightness.values.length, 2);
    });
  });
}
