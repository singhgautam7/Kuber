// Pro trial card merged into the Home suggestion system; the Home Pro button
// always opens /pro; the Pro page opens the checklist sheet.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/features/home_v2/data/home_v2_state.dart';
import 'package:kuber/features/home_v2/engine/suggestion_engine.dart';
import 'package:kuber/features/home_v2/providers/home_suggestion_provider.dart';
import 'package:kuber/features/home_v2/providers/home_v2_provider.dart';
import 'package:kuber/features/home_v2/widgets/suggestion_card.dart';
import 'package:kuber/features/pro/home/premium_home_button.dart';
import 'package:kuber/features/pro/paywall/billing_ui_state.dart';
import 'package:kuber/features/pro/paywall/paywall_trial_section.dart';
import 'package:kuber/features/pro/paywall/pro_state.dart';
import 'package:kuber/features/pro/promo/home_promo_banner.dart';
import 'package:kuber/features/pro/trial/trial_checklist.dart';
import 'package:kuber/features/pro/trial/trial_state.dart';
import 'package:kuber/features/pro/trial/trial_suggestions.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/kuber_bottom_sheet.dart';

import '../../features/pro/trial_ui_harness.dart';
import '../../helpers/isar_test_helper.dart';

Widget _router(Widget home, {TrialInfo? trial, KuberProState pro = const KuberProState()}) {
  final router = GoRouter(routes: [
    GoRoute(path: '/', builder: (_, _) => Scaffold(body: Center(child: home))),
    GoRoute(path: '/pro', builder: (_, _) => const Scaffold(body: Text('PRO PAGE'))),
  ]);
  return ProviderScope(
    overrides: [
      proTrialProvider.overrideWith(() => FakeTrial(trial ?? activeTrial())),
      kuberProStateProvider.overrideWith(() => FakePro(pro)),
      proBootstrapLoadingProvider.overrideWith((_) => false),
    ],
    child: MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

void main() {
  late Isar isar;
  setUpAll(() async => initialiseIsarForTests());
  setUp(() async {
    isar = await openTestIsar();
    await resetTrialPrefs();
    TrialSession.sheetShown = false;
  });
  tearDown(() async {
    TrialSession.sheetShown = false;
    await closeAndCleanIsar(isar);
  });

  group('Home Pro button (regression guard)', () {
    for (final (name, trial) in [
      ('in a trial', activeTrial()),
      ('last day of a trial', activeTrial(daysAgo: 13)),
      ('outside a trial', eligibleTrial()),
    ]) {
      testWidgets('opens /pro $name, never the checklist sheet', (t) async {
        await setView(t);
        await t.pumpWidget(_router(const PremiumHomeButton(), trial: trial));
        await t.pumpAndSettle();
        await t.tap(find.byType(PremiumHomeButton));
        await t.pumpAndSettle();
        expect(find.text('PRO PAGE'), findsOneWidget);
        expect(find.textContaining('tried'), findsNothing);
      });
    }
  });

  group('Pro page', () {
    Widget page(TrialInfo trial) => trialApp(
          trial: trial,
          body: (_) => const SingleChildScrollView(child: PaywallTrialSection()),
        );

    testWidgets('Explore Pro features opens the checklist sheet in a trial', (t) async {
      await setView(t, const Size(412, 1200));
      await t.pumpWidget(page(activeTrial(daysAgo: 5)));
      await t.pumpAndSettle();
      expect(find.text('See all'), findsNothing);
      await t.tap(find.text('Explore Pro features'));
      await t.pumpAndSettle();
      expect(find.byType(KuberBottomSheet), findsOneWidget);
    });

    testWidgets('no Explore button after the trial', (t) async {
      await setView(t, const Size(412, 1200));
      await t.pumpWidget(page(endedTrial()));
      await t.pumpAndSettle();
      expect(find.text('Explore Pro features'), findsNothing);
    });
  });

  group('Home suggestion', () {
    final graduated = HomeV2Snapshot(
      cohort: HomeCohort.v2,
      gsGraduatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      gsGraduationReason: GsGraduation.migrated,
    );

    Future<ProviderContainer> make(TrialInfo trial) async {
      final c = ProviderContainer(overrides: [
        homeV2BootProvider.overrideWithValue(graduated),
        homePromoVisibleProvider.overrideWith((ref) => false),
        isarProvider.overrideWithValue(isar),
        proTrialProvider.overrideWith(() => FakeTrial(trial)),
        kuberProStateProvider.overrideWith(() => FakePro(const KuberProState())),
      ]);
      addTearDown(c.dispose);
      c.read(trialSuggestionsProvider);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
      return c;
    }

    SgType? shown(ProviderContainer c) => c.read(homeSuggestionProvider).card?.type;

    test('during a trial the feature suggestion is the one card; dismiss hides it', () async {
      final c = await make(activeTrial());
      final n = c.read(homeSuggestionProvider.notifier);
      await n.dismiss(kWhyKuberCard);
      await n.runNow();
      expect(shown(c), SgType.proTrialSuggestion);
      final card = c.read(homeSuggestionProvider).card!;
      expect(card.data['feature'], ProTrialFeature.ask.name);
      // The day's feature is committed (one new card per day).
      expect(c.read(trialSuggestionsProvider).dayFeature, ProTrialFeature.ask);

      await n.dismiss(card);
      expect(shown(c), isNull);
      expect(c.read(trialSuggestionsProvider).dismissed, contains(ProTrialFeature.ask));
      await n.undoDismiss(card);
      expect(c.read(trialSuggestionsProvider).dismissed, isEmpty);
      expect(shown(c), SgType.proTrialSuggestion);
    });

    test('day 12 to 14 shows the reminder instead', () async {
      final c = await make(activeTrial(daysAgo: 13));
      final n = c.read(homeSuggestionProvider.notifier);
      await n.dismiss(kWhyKuberCard);
      await n.runNow();
      expect(shown(c), SgType.proTrialReminder);
      await n.dismiss(c.read(homeSuggestionProvider).card!);
      expect(c.read(trialSuggestionsProvider).reminderDismissed, contains('last'));
    });

    test('nothing in the sheet session', () async {
      TrialSession.sheetShown = true;
      final c = await make(activeTrial());
      final n = c.read(homeSuggestionProvider.notifier);
      await n.dismiss(kWhyKuberCard);
      await n.runNow();
      expect(shown(c), isNull);
    });

    testWidgets('renders through SuggestionCard with overline, See all and Dismiss', (t) async {
      await setView(t, const Size(412, 900));
      await t.pumpWidget(ProviderScope(
        overrides: [
          proTrialProvider.overrideWith(() => FakeTrial(activeTrial())),
          kuberProStateProvider.overrideWith(() => FakePro(const KuberProState())),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SuggestionCard(
              candidate: SgCandidate(
                type: SgType.proTrialSuggestion,
                key: 'pro_trial_s_ask',
                data: {'feature': ProTrialFeature.ask.name},
              ),
            ),
          ),
        ),
      ));
      await t.pumpAndSettle();
      expect(find.text('PRO TRIAL · 0 OF 10 TRIED'), findsOneWidget);
      expect(find.text('Ask Kuber anything'), findsOneWidget);
      expect(find.text('See all'), findsOneWidget);
      expect(find.text('Not now'), findsNothing);
    });

    test('Home no longer builds ProSuggestionSlot', () {
      final src = File('lib/features/dashboard/screens/dashboard_screen.dart').readAsStringSync();
      expect(src.contains('ProSuggestionSlot'), isFalse);
    });
  });
}
