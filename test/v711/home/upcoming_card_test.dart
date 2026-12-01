// v7.1.1 Home: Upcoming events card header action + goldens.
//   flutter test --update-goldens test/v711/home/upcoming_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/reminders/data/reminder.dart';
import 'package:kuber/features/upcoming_events/engine/event_aggregator.dart';
import 'package:kuber/features/upcoming_events/providers/upcoming_events_provider.dart';
import 'package:kuber/features/upcoming_events/widgets/upcoming_events_widget.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';

UpcomingEvent _ev(String title, int day, {double? amount}) => ReminderEvent(Reminder()
  ..title = title
  ..dueAt = DateTime(2026, 12, day)
  ..amount = amount
  ..transactionType = amount == null ? null : 'expense'
  ..status = ReminderStatus.pending
  ..createdAt = DateTime(2026, 11, 1)
  ..updatedAt = DateTime(2026, 11, 1));

final _events = [
  for (var i = 0; i < 6; i++) _ev('Reminder ${i + 1}', 3 + i, amount: 500.0 * (i + 1)),
];

Future<String?> _pump(WidgetTester t, List<UpcomingEvent> events,
    {ThemeData? theme, double scale = 1}) async {
  SharedPreferences.setMockInitialValues({});
  t.view.physicalSize = const Size(1080, 1800);
  t.view.devicePixelRatio = 3;
  addTearDown(t.view.reset);
  String? pushed;
  final router = GoRouter(routes: [
    GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(
            body: SingleChildScrollView(child: const UpcomingEventsWidget()))),
    GoRoute(
        path: '/more/upcoming-events',
        builder: (_, _) => const Scaffold(body: Text('FULL SCREEN HERE'))),
  ]);
  await t.pumpWidget(ProviderScope(
    overrides: [upcomingEventsProvider.overrideWith((ref) => Stream.value(events))],
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: theme ?? AppTheme.light(const Locale('en')),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!),
    ),
  ));
  await settleFonts(t);
  return pushed;
}

void main() {
  setUpAll(() async {
    await initialiseIsarForTests();
    await loadGoldenFonts();
  });

  testWidgets('header action is View all and opens the full screen', (t) async {
    await _pump(t, _events);
    expect(find.text('View all'), findsOneWidget);
    expect(find.text('Next 30 days'), findsNothing);
    expect(find.text('Last 30 days'), findsNothing);
    await t.tap(find.text('View all'));
    await t.pumpAndSettle();
    expect(find.text('FULL SCREEN HERE'), findsOneWidget);
  });

  testWidgets('+N more still opens the full screen', (t) async {
    await _pump(t, _events);
    expect(find.text('+ 2 more →'), findsOneWidget);
    await t.tap(find.text('+ 2 more →'));
    await t.pumpAndSettle();
    expect(find.text('FULL SCREEN HERE'), findsOneWidget);
  });

  testWidgets('empty state', (t) async {
    await _pump(t, const []);
    expect(find.text('No upcoming events in the next 30 days'), findsOneWidget);
    expect(find.text('View all'), findsOneWidget);
  });

  final en = const Locale('en');
  final variants = <String, (ThemeData, double)>{
    'signature_light': (AppTheme.light(en), 1),
    'signature_dark': (AppTheme.dark(en), 1),
    'ember_light': (AppTheme.light(en, ThemeVariant.ember), 1),
    'pure_black': (AppTheme.dark(en, ThemeVariant.signature, true), 1),
    'font_2x': (AppTheme.light(en), 2),
  };
  variants.forEach((name, v) {
    testWidgets('golden $name', (t) async {
      await _pump(t, _events, theme: v.$1, scale: v.$2);
      await expectLater(find.byType(Scaffold),
          matchesGoldenFile('../../goldens/v711/home/upcoming_card_$name.png'));
    });
  });
}
