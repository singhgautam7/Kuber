import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kuber/core/motion/motion.dart';
import 'package:kuber/features/pro/paywall/pro_feature.dart';
import 'package:kuber/features/pro/paywall/pro_page_extras.dart';
import 'package:kuber/features/pro/paywall/paywall_screen.dart';
import 'package:kuber/features/pro/paywall/pro_state.dart';
import 'package:kuber/features/pro/trial/trial_state.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/kuber_comparison_table.dart';

import '../../features/pro/trial_ui_harness.dart';

/// Where "Take me there" goes for each feature (the More tab entries today).
const kProRoutes = <ProFeatureKey, String>{
  ProFeatureKey.analytics: '/advanced-analytics',
  ProFeatureKey.dashboard: '/advanced-history',
  ProFeatureKey.sms: '/more/sms-import',
  ProFeatureKey.reminders: '/more/reminders',
  ProFeatureKey.backups: '/more/data/automatic-backups',
  ProFeatureKey.themes: '/more/settings/theme',
  ProFeatureKey.notes: '/more/notes',
  ProFeatureKey.ask: '/more/ask-kuber',
  ProFeatureKey.cards: '/cards',
};

/// The table label of each feature, from the real rows.
final kProLabels = <ProFeatureKey, String>{
  for (final e in kProComparisonRows)
    if (e is ComparisonRow) e.id! as ProFeatureKey: e.feature,
};

enum ProUser { free, trial, subscribed, expired }

KuberProState stateFor(ProUser u) => switch (u) {
      ProUser.subscribed => KuberProState.purchased(plan: ProPlan.yearly),
      ProUser.trial => KuberProState(trialEndsAt: kNow.add(const Duration(days: 9))),
      _ => const KuberProState(),
    };

TrialInfo trialFor(ProUser u) => switch (u) {
      ProUser.trial => activeTrial(),
      ProUser.expired => endedTrial(),
      _ => eligibleTrial(),
    };

/// The real Pro page in a router with a stub for every destination.
Widget proPageApp(
  ProUser user, {
  required GoRouter router,
  ThemeData? theme,
  double textScale = 1,
}) {
  return ProviderScope(
    overrides: [
      proTrialProvider.overrideWith(() => FakeTrial(trialFor(user))),
      kuberProStateProvider.overrideWith(() => FakePro(stateFor(user))),
      hadPriorProProvider.overrideWith((ref) => false),
    ],
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: theme,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
        child: MotionScope(level: MotionLevel.off, systemOff: false, child: child!),
      ),
    ),
  );
}

GoRouter proRouter() => GoRouter(
      initialLocation: '/pro',
      routes: [
        GoRoute(path: '/', builder: (_, __) => const Scaffold(body: Text('home'))),
        GoRoute(path: '/pro', builder: (_, __) => const KuberProPaywallScreen()),
        for (final r in kProRoutes.values)
          GoRoute(path: r, builder: (_, __) => Scaffold(body: Text('dest:$r'))),
      ],
    );

String location(GoRouter r) =>
    r.routerDelegate.currentConfiguration.last.matchedLocation;

/// Bounded settle: the manage page keeps a looping animation alive.
Future<void> settle(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> openRow(WidgetTester t, ProFeatureKey k) async {
  final f = find.text(kProLabels[k]!);
  await t.ensureVisible(f);
  await t.pump();
  await t.tap(f);
  await settle(t);
}

void closeSheet(WidgetTester t) =>
    Navigator.of(t.element(find.byType(KuberComparisonTable)), rootNavigator: true).pop();
