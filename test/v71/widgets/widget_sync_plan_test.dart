import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/widget_sync_plan.dart';

void main() {
  group('affected kinds', () {
    test('a transaction change syncs net, recent, trends, donut, budget, account, today, calendar, ledger', () {
      expect(
        affectedKinds([WidgetSource.transactions]),
        {
          WidgetKind.net,
          WidgetKind.recent,
          WidgetKind.trends,
          WidgetKind.donut,
          WidgetKind.budget,
          WidgetKind.account,
          WidgetKind.today,
          WidgetKind.calendar,
          WidgetKind.ledger,
        },
      );
    });

    test('a note change only syncs notes, an SMS change only the badge', () {
      expect(affectedKinds([WidgetSource.notes]), {WidgetKind.notes});
      expect(affectedKinds([WidgetSource.sms]), {WidgetKind.sms});
      expect(affectedKinds([WidgetSource.budgets]), {WidgetKind.budget, WidgetKind.today});
      expect(affectedKinds([WidgetSource.schedule]), {WidgetKind.events});
    });

    test('currency or format change redraws every money widget, not notes, sms or quick actions', () {
      final k = affectedKinds([WidgetSource.format]);
      expect(k, containsAll([WidgetKind.net, WidgetKind.account, WidgetKind.recent, WidgetKind.trends]));
      expect(k, isNot(contains(WidgetKind.notes)));
      expect(k, isNot(contains(WidgetKind.sms)));
      expect(k, isNot(contains(WidgetKind.quick)));
    });

    test('sources union', () {
      expect(
        affectedKinds([WidgetSource.notes, WidgetSource.sms]),
        {WidgetKind.notes, WidgetKind.sms},
      );
    });

    test('retired providers ride with their replacement kind', () {
      expect(WidgetKind.trends.providers, contains('ChartCompactWidgetProvider'));
      expect(WidgetKind.quick.providers, containsAll([
        'QuickActionsWidgetProvider',
        'QuickActionsExtendedWidgetProvider',
        'QuickActionsV2WidgetProvider',
      ]));
    });
  });

  group('debouncer', () {
    const gap = Duration(milliseconds: 60);
    Future<void> wait(int ms) => Future<void>.delayed(Duration(milliseconds: ms));

    test('batches changes into one fire after the quiet period', () async {
      final fired = <Set<WidgetKind>>[];
      final d = WidgetSyncDebouncer(onFire: fired.add, delay: gap);
      d.mark([WidgetKind.net]);
      await wait(35);
      d.mark([WidgetKind.notes]);
      await wait(35);
      expect(fired, isEmpty, reason: 'the second mark restarted the timer');
      await wait(80);
      expect(fired, hasLength(1));
      expect(fired.single, {WidgetKind.net, WidgetKind.notes});
      expect(d.hasPending, isFalse);
    });

    test('default quiet period is one second', () {
      expect(WidgetSyncDebouncer(onFire: (_) {}).delay, const Duration(seconds: 1));
    });

    test('flush fires at once and never fires empty', () async {
      final fired = <Set<WidgetKind>>[];
      final d = WidgetSyncDebouncer(onFire: fired.add, delay: gap);
      d.flush();
      expect(fired, isEmpty);
      d.mark([WidgetKind.sms]);
      d.flush();
      expect(fired.single, {WidgetKind.sms});
      await wait(120);
      expect(fired, hasLength(1), reason: 'the timer was cancelled by flush');
    });

    test('dispose drops pending work', () async {
      final fired = <Set<WidgetKind>>[];
      final d = WidgetSyncDebouncer(onFire: fired.add, delay: gap);
      d.mark([WidgetKind.net]);
      d.dispose();
      await wait(120);
      expect(fired, isEmpty);
    });
  });

  group('options', () {
    test('round trip keeps every field', () {
      const o = WidgetOptions(
        mode: WidgetColorMode.dark,
        opacity: 60,
        hide: true,
        period: 'week',
        accountId: '42',
        range: '6M',
        buttons: ['voice', 'add'],
      );
      final back = WidgetOptions.decode(o.encode());
      expect(back.mode, WidgetColorMode.dark);
      expect(back.opacity, 60);
      expect(back.hide, isTrue);
      expect(back.period, 'week');
      expect(back.accountId, '42');
      expect(back.range, '6M');
      expect(back.buttons, ['voice', 'add']);
    });

    test('defaults: app accent, 100 %, amounts shown, 8 buttons with Voice add', () {
      final o = WidgetOptions.decode(null);
      expect(o.mode, WidgetColorMode.app);
      expect(o.opacity, 100);
      expect(o.hide, isFalse);
      expect(o.buttons, hasLength(8));
      expect(o.buttons, contains('voice'));
    });

    test('opacity snaps to 10 % steps inside 0..100; buttons capped at 8, unknown dropped', () {
      final o = WidgetOptions.fromJson({
        'opacity': 137,
        'buttons': ['add', 'nope', 'voice', 'recurring', 'loan', 'invest', 'lend', 'ask', 'calc', 'notes'],
      });
      expect(o.opacity, 100);
      expect(WidgetOptions.fromJson({'opacity': 44}).opacity, 40);
      expect(WidgetOptions.fromJson({'opacity': -5}).opacity, 0);
      expect(o.buttons, hasLength(8));
      expect(o.buttons, isNot(contains('nope')));
    });

    test('bad input falls back to defaults', () {
      expect(WidgetOptions.decode('not json').mode, WidgetColorMode.app);
      expect(WidgetOptions.fromJson({'mode': 'neon'}).mode, WidgetColorMode.app);
      expect(WidgetOptions.fromJson({'range': 'ALL'}).range, '7D');
    });

    test('each colour mode parses by name', () {
      for (final m in WidgetColorMode.values) {
        expect(WidgetOptions.fromJson({'mode': m.name}).mode, m);
      }
    });
  });

  group('retired widgets migrate to the new designs', () {
    test('Chart compact becomes Trends at 7D', () {
      expect(WidgetOptions.migrateRetired('ChartCompactWidgetProvider').range, '7D');
    });

    test('Quick Actions 4x1 keeps its four buttons', () {
      expect(WidgetOptions.migrateRetired('QuickActionsWidgetProvider').buttons,
          ['add', 'recurring', 'ask', 'sms']);
    });

    test('Quick Actions Extended keeps its eight buttons', () {
      final b = WidgetOptions.migrateRetired('QuickActionsExtendedWidgetProvider').buttons;
      expect(b, ['add', 'recurring', 'loan', 'invest', 'lend', 'ask', 'calc', 'notes']);
      expect(b.every(kQuickButtonIds.contains), isTrue);
    });

    test('others get defaults', () {
      expect(WidgetOptions.migrateRetired('MonthlyNetWidgetProvider').opacity, 100);
    });
  });
}
