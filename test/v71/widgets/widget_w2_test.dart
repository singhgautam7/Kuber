// W2: the six new home screen widgets (Ask Kuber bar, Voice add, Quick add,
// Today's spending, Lent and borrowed, Spending calendar) and the gallery list.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/widget_payloads.dart';
import 'package:kuber/core/services/widget_sync_plan.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/budgets/data/budget.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/widgets_gallery/data/widget_catalog.dart';

Transaction txn(String type, double amount, DateTime at, {String cat = '1', String? linked, String name = ''}) =>
    Transaction()
      ..name = name
      ..amount = amount
      ..type = type
      ..categoryId = cat
      ..accountId = '10'
      ..linkedRuleId = linked
      ..createdAt = at
      ..updatedAt = at;

Budget weekly(String cat, double amount, {bool active = true}) => Budget()
  ..categoryId = cat
  ..amount = amount
  ..periodType = BudgetPeriodType.weekly
  ..startDate = DateTime(2026, 1, 1)
  ..isRecurring = true
  ..isActive = active;

Ledger ledger(String uid, String type, double amount, {DateTime? due, bool settled = false, String who = 'Rahul'}) => Ledger()
  ..uid = uid
  ..personName = who
  ..personNameLower = who.toLowerCase()
  ..type = type
  ..originalAmount = amount
  ..accountId = '10'
  ..categoryId = '1'
  ..expectedDate = due
  ..isSettled = settled
  ..createdAt = DateTime(2026, 11, 1)
  ..updatedAt = DateTime(2026, 11, 1);

void main() {
  // Sunday 29 Nov 2026: the week started on Monday 23 Nov.
  final now = DateTime(2026, 11, 29, 14, 30);
  final f = AppFormatter();

  group('sync plan: what triggers the new kinds', () {
    test('Today and the calendar depend on transactions (Today also on budgets), not on notes, accounts or SMS', () {
      for (final k in [WidgetKind.today, WidgetKind.calendar]) {
        expect(affectedKinds([WidgetSource.transactions]), contains(k));
        expect(affectedKinds([WidgetSource.format]), contains(k));
        for (final s in [WidgetSource.notes, WidgetSource.sms, WidgetSource.accounts, WidgetSource.categories, WidgetSource.schedule]) {
          expect(affectedKinds([s]), isNot(contains(k)), reason: '${k.name} must ignore $s');
        }
      }
      expect(affectedKinds([WidgetSource.budgets]), contains(WidgetKind.today));
      expect(affectedKinds([WidgetSource.budgets]), isNot(contains(WidgetKind.calendar)));
    });

    test('Lent and borrowed depends on ledger entries and their payments (transactions)', () {
      expect(affectedKinds([WidgetSource.ledger]), {WidgetKind.ledger});
      expect(affectedKinds([WidgetSource.transactions]), contains(WidgetKind.ledger));
      expect(affectedKinds([WidgetSource.format]), contains(WidgetKind.ledger));
      expect(affectedKinds([WidgetSource.schedule]), {WidgetKind.events}, reason: 'reminders and loans leave the ledger widget alone');
    });

    test('the shortcut widgets have no data, so no source ever triggers them', () {
      final all = {for (final s in WidgetSource.values) ...affectedKinds([s])};
      for (final k in [WidgetKind.ask, WidgetKind.voice, WidgetKind.quickAdd, WidgetKind.quick]) {
        expect(all, isNot(contains(k)));
      }
    });

    test('ids and providers are unique; the six new providers are registered', () {
      expect(WidgetKind.values.map((k) => k.id).toSet().length, WidgetKind.values.length);
      final providers = [for (final k in WidgetKind.values) ...k.providers];
      expect(providers.toSet().length, providers.length);
      expect(WidgetKind.values.length, 16);
      final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
      for (final p in providers) {
        expect(manifest, contains('.widgets.$p'), reason: p);
      }
    });

    test('Dart and native agree on the kind ids and the new providers', () {
      final kt = File('android/app/src/main/kotlin/com/grs/kuber/widgets/WidgetKind.kt').readAsStringSync();
      final native = RegExp(r'^\s+[A-Z_]+\(\s*"(\w+)"', multiLine: true).allMatches(kt).map((m) => m.group(1)!).toSet();
      expect(native, WidgetKind.values.map((k) => k.id).toSet());
      for (final p in [for (final k in WidgetKind.values) ...k.providers]) {
        expect(kt, contains('"$p" to'), reason: p);
        expect(File('android/app/src/main/kotlin/com/grs/kuber/widgets/$p.kt').existsSync(), isTrue, reason: p);
      }
    });
  });

  group('options of the new widgets, in every colour mode', () {
    test('mode, background and hide amounts round trip; the shortcut widgets keep defaults for the rest', () {
      for (final m in WidgetColorMode.values) {
        for (final hide in [false, true]) {
          final o = WidgetOptions(mode: m, opacity: 0, hide: hide);
          final back = WidgetOptions.decode(o.encode());
          expect((back.mode, back.opacity, back.hide), (m, 0, hide));
          expect(back.period, 'month');
        }
      }
    });
  });

  group("Today's spending budget line", () {
    test('no weekly budget gives an empty line and the week start', () {
      final out = WidgetPayloads.todayBudget(const [], const [], f, now);
      expect(out['state'], 'empty');
      expect(out['weekStart'], WidgetPayloads.epochDay(DateTime(2026, 11, 23)));
    });

    test('left this week counts this week only, active weekly budgets only', () {
      final out = WidgetPayloads.todayBudget(
        [
          txn('expense', 300, DateTime(2026, 11, 24)),
          txn('expense', 200, DateTime(2026, 11, 29, 9)),
          txn('expense', 999, DateTime(2026, 11, 22)), // last week
          txn('expense', 50, DateTime(2026, 11, 25), cat: '2'), // not budgeted
          txn('income', 70, DateTime(2026, 11, 25)),
        ],
        [weekly('1', 1000), weekly('3', 500, active: false)],
        f, now,
      );
      expect(out['state'], 'populated');
      expect(out['leftS'], f.formatCurrency(500));
      expect(out['frac'], closeTo(0.5, 1e-9));
      expect(out['status'], 'normal');
    });

    test('near and over', () {
      Map<String, dynamic> at(double spent) =>
          WidgetPayloads.todayBudget([txn('expense', spent, DateTime(2026, 11, 29))], [weekly('1', 1000)], f, now);
      expect(at(950)['status'], 'near');
      final over = at(1200);
      expect(over['status'], 'over');
      expect(over['leftS'], f.formatCurrency(0));
      expect(over['frac'], 1.0);
    });

    test('today, the week and the month come from the series by calendar day', () {
      final s = WidgetPayloads.series([
        txn('expense', 100, DateTime(2026, 11, 29, 8)),
        txn('expense', 40, DateTime(2026, 11, 29, 20)),
        txn('expense', 60, DateTime(2026, 11, 23)),
        txn('expense', 500, DateTime(2026, 11, 1)),
      ], now);
      final dExp = (s['dExp'] as List).cast<double>();
      final anchor = s['anchor'] as int;
      double on(DateTime d) => dExp[dExp.length - 1 - (anchor - WidgetPayloads.epochDay(d))];
      expect(on(DateTime(2026, 11, 29)), 140);
      expect(on(DateTime(2026, 11, 23)), 60);
      expect(on(DateTime(2026, 11, 1)), 500, reason: 'the whole month is inside the 62 days the calendar needs');
      expect(jsonEncode(s), isNotEmpty);
    });
  });

  group('Lent and borrowed', () {
    test('no open ledger is the empty state', () {
      expect(WidgetPayloads.ledger(const [], const [], f, now)['state'], 'empty');
      expect(WidgetPayloads.ledger([ledger('a', 'lent', 100, settled: true)], const [], f, now)['state'], 'empty');
    });

    test('get back, owe and the next due after payments', () {
      final out = WidgetPayloads.ledger(
        [
          ledger('a', 'lent', 10000, due: DateTime(2026, 12, 5)),
          ledger('b', 'lent', 5000, who: 'Meera'),
          ledger('c', 'borrowed', 8000, due: DateTime(2026, 12, 20), who: 'Bank pal'),
        ],
        [
          txn('income', 2500, DateTime(2026, 11, 20), linked: 'a'),
          txn('expense', 1000, DateTime(2026, 11, 21), linked: 'c', name: 'Repay'),
          txn('expense', 7777, DateTime(2026, 11, 21), linked: 'zzz'),
          txn('expense', 3, DateTime(2026, 11, 21)),
        ],
        f, now,
      );
      expect(out['state'], 'populated');
      expect(out['get'], 12500);
      expect(out['owe'], 7000);
      expect(out['getS'], f.formatCurrency(12500));
      expect(out['oweS'], f.formatCurrency(7000));
      final next = out['next'] as Map;
      expect(next['name'], 'Rahul');
      expect(next['amountS'], f.formatCurrency(7500));
      expect(next['day'], WidgetPayloads.epochDay(DateTime(2026, 12, 5)));
    });

    test('no due date, no next line; the payload is plain JSON', () {
      final out = WidgetPayloads.ledger([ledger('a', 'lent', 100)], const [], f, now);
      expect(out.containsKey('next'), isFalse);
      expect(jsonDecode(jsonEncode(out)), isA<Map>());
    });
  });

  group('gallery', () {
    test('all 16 designs are listed, the six new ones are marked New', () {
      expect(kWidgetSpecs.length, 16);
      expect({for (final s in kWidgetSpecs) s.kind}, WidgetKind.values.toSet());
      expect({for (final s in kWidgetSpecs.where((s) => s.isNew)) s.kind},
          {WidgetKind.ask, WidgetKind.voice, WidgetKind.quickAdd, WidgetKind.today, WidgetKind.ledger, WidgetKind.calendar});
    });

    test('the retired designs are not offered, but their providers stay registered natively', () {
      const retired = ['ChartCompactWidgetProvider', 'QuickActionsWidgetProvider', 'QuickActionsExtendedWidgetProvider'];
      final pinned = kWidgetSpecs.map((s) => s.provider).toList();
      for (final r in retired) {
        expect(pinned, isNot(contains(r)));
        expect(File('android/app/src/main/AndroidManifest.xml').readAsStringSync(), contains('.widgets.$r'));
      }
      expect(pinned.toSet().length, 16);
    });

    test('default sizes follow the handoff table', () {
      String d(WidgetKind k) => sizeLabel(specOf(k).defaultSize);
      expect(d(WidgetKind.net), '2×2');
      expect(d(WidgetKind.ask), '4×1');
      expect(d(WidgetKind.voice), '1×1');
      expect(d(WidgetKind.quickAdd), '1×1');
      expect(d(WidgetKind.today), '2×1');
      expect(d(WidgetKind.ledger), '2×2');
      expect(d(WidgetKind.calendar), '4×3');
      expect(specOf(WidgetKind.calendar).sizes.map(sizeLabel), ['4×3', '4×4']);
      expect(specOf(WidgetKind.today).sizes.map(sizeLabel), ['2×1', '2×2']);
    });

    test('every design has a picker name, description and preview layout in every language', () {
      for (final dir in ['values', 'values-hi', 'values-mr', 'values-bn', 'values-pa', 'values-ta', 'values-te', 'values-ml', 'values-kn']) {
        final xml = File('android/app/src/main/res/$dir/widget_strings.xml').readAsStringSync();
        for (final k in WidgetKind.values) {
          expect(xml, contains('name="w_name_${k.id}"'), reason: '$dir ${k.id}');
          expect(xml, contains('name="w_desc_${k.id}"'), reason: '$dir ${k.id}');
        }
      }
      for (final k in WidgetKind.values) {
        expect(File('android/app/src/main/res/layout-v31/w_pv_${k.id}.xml').existsSync(), isTrue, reason: k.id);
      }
    });
  });
}
