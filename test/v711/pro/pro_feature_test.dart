import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kuber/features/pro/paywall/pro_feature.dart';
import 'package:kuber/features/pro/paywall/pro_feature_sheet.dart';
import 'package:kuber/features/pro/trial/widgets/trial_checklist_sheet.dart';
import 'package:kuber/features/pro/trial/widgets/trial_sheet.dart';
import 'package:kuber/features/pro/trial/trial_state.dart';
import 'package:kuber/l10n/app_localizations_en.dart';
import 'package:kuber/shared/widgets/kuber_comparison_table.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';

import '../../features/pro/trial_ui_harness.dart';
import 'pro_harness.dart';

void main() {
  final en = AppLocalizationsEn();

  setUp(() => resetTrialPrefs());

  Future<GoRouterHandle> pump(WidgetTester t, ProUser u) async {
    await setView(t, const Size(412, 4000));
    final r = proRouter();
    await t.pumpWidget(proPageApp(u, router: r));
    await settle(t);
    return GoRouterHandle(r);
  }

  for (final u in ProUser.values) {
    testWidgets('every row opens its feature sheet: ${u.name}', (t) async {
      await pump(t, u);
      expect(find.byType(KuberInkWell).evaluate().length >= ProFeatureKey.values.length, isTrue);
      for (final k in ProFeatureKey.values) {
        await openRow(t, k);
        expect(find.byType(ProFeatureSheet), findsOneWidget, reason: k.name);
        expect(find.text(k.title(en)), findsWidgets, reason: k.name);
        expect(find.text(k.description(en)), findsOneWidget, reason: k.name);
        for (final p in k.points(en)) {
          expect(find.text(p.$2), findsOneWidget, reason: '${k.name} ${p.$2}');
        }
        expect(find.text(en.v711ProTakeMeThere),
            k.hasDestination ? findsOneWidget : findsNothing);
        closeSheet(t);
        await settle(t);
        expect(find.byType(ProFeatureSheet), findsNothing);
      }
    });
  }

  testWidgets('group headers are not tappable', (t) async {
    await pump(t, ProUser.free);
    for (final g in ['ADVANCED FEATURES', 'USAGE LIMITS', 'ALWAYS FREE FOR EVERYONE']) {
      await t.ensureVisible(find.text(g));
      await t.tap(find.text(g));
      await settle(t);
      expect(find.byType(ProFeatureSheet), findsNothing, reason: g);
    }
    final table = find.byType(KuberComparisonTable);
    expect(find.descendant(of: table, matching: find.byType(KuberInkWell)).evaluate().length,
        ProFeatureKey.values.length);
  });

  for (final u in [ProUser.subscribed, ProUser.free]) {
    testWidgets('Take me there opens the destination: ${u.name}', (t) async {
      for (final e in kProRoutes.entries) {
        final h = await pump(t, u);
        await openRow(t, e.key);
        await t.tap(find.text(en.v711ProTakeMeThere));
        await settle(t);
        final gated = u == ProUser.free &&
            (e.key == ProFeatureKey.analytics || e.key == ProFeatureKey.dashboard);
        if (gated) {
          // Today's behaviour: the existing gate sheet, no navigation.
          expect(location(h.router), '/pro', reason: e.key.name);
          expect(find.text('See Kuber Pro'), findsOneWidget, reason: e.key.name);
        } else {
          expect(location(h.router), e.value, reason: e.key.name);
          expect(find.text('dest:${e.value}'), findsOneWidget);
        }
      }
    });
  }

  test('no em or en dash in any v711Pro string, any language', () {
    for (final f in Directory('lib/l10n').listSync().whereType<File>()) {
      if (!f.path.endsWith('.arb')) continue;
      final m = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      for (final e in m.entries) {
        if (!e.key.startsWith('v711Pro')) continue;
        expect(e.value.toString().contains(RegExp('[—–]')), isFalse, reason: '${f.path} ${e.key}');
      }
      expect(m.keys.where((k) => k.startsWith('v711Pro')).length, 61, reason: f.path);
    }
  });

  testWidgets('trial sheet table stays static', (t) async {
    await setView(t);
    await resetTrialPrefs();
    await t.pumpWidget(trialApp(
      trial: activeTrial(),
      body: (_) => openButton((c) => showTrialSheet(c, TrialStartOutcome.started)),
    ));
    await t.tap(find.text('open'));
    await settle(t);
    final tables = find.byType(KuberComparisonTable);
    if (tables.evaluate().isNotEmpty) {
      expect(t.widget<KuberComparisonTable>(tables).onRowTap, isNull);
    }
  });

  testWidgets('trial Explore Pro features still opens its sheet', (t) async {
    await pump(t, ProUser.trial);
    final f = find.text(en.proCardExplore);
    await t.ensureVisible(f);
    await t.tap(f);
    await settle(t);
    expect(find.byType(TrialChecklistSheet), findsOneWidget);
  });
}

class GoRouterHandle {
  GoRouterHandle(this.router);
  final GoRouter router;
}
