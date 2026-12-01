// v7.1.1 More search: custom dashboards, budgets, saved calculations, bill
// splits, themes, widgets and note text are found and open their destination;
// nothing queries per keystroke.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/advanced_history/data/saved_filter.dart';
import 'package:kuber/features/budgets/data/budget.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/more/more_search_index.dart';
import 'package:kuber/features/more/screens/more_search_screen.dart';
import 'package:kuber/features/notes/data/kuber_note.dart';
import 'package:kuber/features/pro/paywall/pro_state.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/tools/bill_splitter/data/bill.dart';
import 'package:kuber/features/tools/saved/data/saved_calculation.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/isar_test_helper.dart';

class _Pro extends KuberProStateNotifier {
  @override
  KuberProState build() => KuberProState.purchased(plan: ProPlan.lifetime, activatedAt: DateTime(2026, 8, 12));
}

class _Counter extends ProviderObserver {
  int events = 0;
  @override
  void didAddProvider(ProviderBase<Object?> p, Object? v, ProviderContainer c) => events++;
  @override
  void didUpdateProvider(ProviderBase<Object?> p, Object? a, Object? b, ProviderContainer c) => events++;
}

void main() {
  setUpAll(() => initializeDateFormatting());
  final l = lookupAppLocalizations(const Locale('en'));

  group('index', () {
    List<MoreSearchItem> items(MoreSearchData d) => MoreSearchItems.build(
          d,
          l: l,
          fmt: AppFormatter(),
          mask: '₹ ••••',
          locale: 'en',
          typeOf: (_) => 'Stocks',
          toolName: (k) => 'Tool $k',
        );

    test('note text: plain text from the delta, capped, no snippet on the row', () {
      expect(notePlainText('[{"insert":"My Secret\\n"}]'), 'my secret');
      expect(notePlainText('[]'), isNull);
      expect(notePlainText('not json'), isNull);
      expect(notePlainText('[{"insert":"${'a' * 9000}"}]')!.length, kNoteSearchChars);
      final n = KuberNote()
        ..id = 1
        ..title = 'Plan'
        ..content = ''
        ..createdAt = DateTime(2026)
        ..updatedAt = DateTime(2026);
      final all = items(MoreSearchData(notes: [n], noteText: {1: 'buy hunter2 tomorrow'}));
      final hit = MoreSearchItems.match(all, 'hunter2', noteTextHit: 'Matches: Note text')[MoreSearchKind.notes]!.single;
      expect(hit.matches, 'Matches: Note text');
      expect('${hit.title}${hit.subtitle}', isNot(contains('hunter2')));
      expect(MoreSearchItems.match(all, 'plan')[MoreSearchKind.notes]!.single.matches, isNull);
    });

    test('an ended budget is left out; the rest are named by category', () {
      Budget b(String cat, {bool recurring = true, DateTime? end}) => Budget()
        ..categoryId = cat
        ..amount = 5000
        ..periodType = BudgetPeriodType.monthly
        ..startDate = DateTime(2026)
        ..endDate = end
        ..isRecurring = recurring;
      final all = items(MoreSearchData(
        budgets: [b('1'), b('2', recurring: false, end: DateTime(2020)), b('9')],
        budgetCategoryNames: {'1': 'Groceries', '2': 'Travel'},
      ));
      final found = MoreSearchItems.match(all, 'o');
      expect(found[MoreSearchKind.budgets]!.map((e) => e.title), ['Groceries']);
      expect(all.single.maskedSubtitle, isNot(contains('5,000')));
    });
  });

  group('on the page', () {
    late Isar isar;
    late int dashId;
    setUpAll(() async {
      SharedPreferences.setMockInitialValues({'kuber_onboarded': true});
      await SharedPreferences.getInstance();
      await initialiseIsarForTests();
      isar = await openTestIsar();
      final now = DateTime(2026, 11, 20);
      await isar.writeTxn(() async {
        final catId = await isar.categorys.put(Category()
          ..name = 'Groceries'
          ..icon = 'category'
          ..colorValue = 0xFF427CCF
          ..type = 'expense');
        await isar.budgets.put(Budget()
          ..categoryId = catId.toString()
          ..amount = 8000
          ..periodType = BudgetPeriodType.monthly
          ..startDate = now
          ..isRecurring = true);
        dashId = await isar.savedFilters.put(SavedFilter()
          ..name = 'Goa trip spends'
          ..queryText = ''
          ..createdAt = now
          ..updatedAt = now);
        await isar.savedCalculations.put(SavedCalculation()
          ..tool = 'emi-calculator'
          ..name = 'Flat in Pune'
          ..inputsJson = '{}'
          ..summary = 'EMI'
          ..savedAt = now
          ..updatedAt = now);
        await isar.bills.put(Bill()
          ..name = 'Diwali dinner'
          ..totalAmount = 4200
          ..paidByPersonName = 'Me'
          ..splitType = 'equal'
          ..participants = []
          ..createdAt = now);
        await isar.kuberNotes.put(KuberNote()
          ..title = 'Trip plan'
          ..content = '[{"insert":"remember the passport photocopies\\n"}]'
          ..createdAt = now
          ..updatedAt = now);
      });
    });
    tearDownAll(() => closeAndCleanIsar(isar).timeout(const Duration(seconds: 3), onTimeout: () {}));

    late _Counter counter;
    final landed = <String>[];
    Future<void> open(WidgetTester t) async {
      landed.clear();
      counter = _Counter();
      final c = ProviderContainer(
        overrides: [isarProvider.overrideWithValue(isar), kuberProStateProvider.overrideWith(_Pro.new)],
        observers: [counter],
      );
      addTearDown(c.dispose);
      await t.runAsync(() => c.read(settingsProvider.future));
      await t.pumpWidget(UncontrolledProviderScope(
        container: c,
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: GoRouter(routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => Builder(
                builder: (ctx) => TextButton(
                  onPressed: () => Navigator.of(ctx).push(
                    MaterialPageRoute<void>(builder: (_) => MoreSearchScreen(hostContext: ctx)),
                  ),
                  child: const Text('open search'),
                ),
              ),
            ),
            for (final p in [
              '/advanced-history',
              '/more/tools/emi-calculator',
              '/more/tools/split-calculator',
              '/more/settings/theme',
              '/more/widgets-gallery',
              '/notes/editor',
            ])
              GoRoute(
                path: p,
                builder: (_, s) {
                  landed.add(s.uri.toString());
                  return Text('page ${s.uri}');
                },
              ),
          ]),
        ),
      ));
      await t.tap(find.text('open search'));
      for (var i = 0; i < 8; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 80)));
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> type(WidgetTester t, String q) async {
      await t.enterText(find.byType(EditableText), q);
      for (var i = 0; i < 6; i++) {
        await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
        await t.pump(const Duration(milliseconds: 150));
      }
    }

    Future<void> tapResult(WidgetTester t, String text) async {
      await t.tap(find.text(text).first);
      for (var i = 0; i < 4; i++) {
        await t.pump(const Duration(milliseconds: 150));
      }
    }

    Future<void> done(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
    }

    testWidgets('a custom dashboard is found and opens with its view applied', (t) async {
      await open(t);
      await type(t, 'goa');
      expect(find.text('Custom Dashboard'), findsWidgets); // group header + subtitle
      await tapResult(t, 'Goa trip spends');
      expect(landed, ['/advanced-history?saved=$dashId']);
      await done(t);
    });

    testWidgets('budget, saved calculation, bill, theme, widget and note text', (t) async {
      await open(t);
      await type(t, 'grocer');
      expect(find.text('Groceries'), findsWidgets);
      expect(find.textContaining('8,000'), findsOneWidget);

      await type(t, 'pune');
      await tapResult(t, 'Flat in Pune');
      expect(landed.single, startsWith('/more/tools/emi-calculator?savedId='));
      await done(t);

      await open(t);
      await type(t, 'diwali');
      await tapResult(t, 'Diwali dinner');
      expect(landed.single, '/more/tools/split-calculator');
      await done(t);

      await open(t);
      await type(t, 'ember');
      await tapResult(t, 'Ember');
      expect(landed.single, startsWith('/more/settings/theme'));
      await done(t);

      await open(t);
      await type(t, l.wdgNameNet.substring(0, 3));
      expect(find.text(l.menuWidgets), findsWidgets);
      await done(t);

      await open(t);
      await type(t, 'passport');
      expect(find.text('Trip plan'), findsOneWidget);
      expect(find.textContaining('passport'), findsWidgets); // the query itself, in the field
      expect(find.text(l.searchMatches(l.v711SearchNoteText)), findsOneWidget);
      await done(t);
    });

    testWidgets('typing runs no provider or database work', (t) async {
      await open(t);
      await type(t, 'g');
      final before = counter.events;
      for (final q in ['go', 'goa', 'goa t', 'grocer', 'pass']) {
        await type(t, q);
      }
      expect(counter.events, before);
      await done(t);
    });
  });
}
