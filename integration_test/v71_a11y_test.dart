// ignore_for_file: depend_on_referenced_packages
// Kuber 7.1.0 screen reader check (Part J): the semantics tree of each new
// screen, every interactive node must have a label (or value). Real TalkBack
// is exercised by hand; this is the repeatable half.
//   flutter test integration_test/v71_a11y_test.dart -d emulator-5554
import 'dart:io';
import 'dart:ui' show CheckedState, Tristate;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/settings/import/import_flow_controller.dart';
import 'package:kuber/features/settings/screens/import_flow_screen.dart';
import 'package:kuber/features/transactions/providers/transaction_provider.dart';
import 'package:kuber/shared/widgets/kuber_nav_bar.dart' show KuberNavFab;
import 'package:shared_preferences/shared_preferences.dart';

import 'smoke_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  final findings = <String>[];

  /// Interactive = has a tap/long-press/increase/decrease/set-text action or a
  /// toggle / checked / text-field flag. It must say what it is.
  void audit(WidgetTester t, String screen) {
    final root = t.binding.rootPipelineOwner.semanticsOwner?.rootSemanticsNode ??
        RendererBinding.instance.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!;
    var interactive = 0;
    void walk(SemanticsNode n, List<String> path) {
      final d = n.getSemanticsData();
      final actions = d.actions;
      final tappable = actions & (SemanticsAction.tap.index | SemanticsAction.longPress.index |
              SemanticsAction.increase.index | SemanticsAction.decrease.index |
              SemanticsAction.setText.index) !=
          0;
      final flags = d.flagsCollection;
      final control = tappable ||
          flags.isToggled != Tristate.none ||
          flags.isChecked != CheckedState.none ||
          flags.isTextField ||
          flags.isButton;
      final hidden = flags.isHidden;
      if (control && !hidden && !n.isMergedIntoParent) {
        interactive++;
        final text = '${d.label} ${d.value} ${d.tooltip}'.trim();
        if (text.isEmpty) {
          findings.add('$screen: unlabeled control at ${n.rect} (${path.take(3).join(' > ')})');
        }
      }
      n.visitChildren((c) {
        walk(c, [...path, d.label.isNotEmpty ? d.label.split('\n').first : '-']);
        return true;
      });
    }

    walk(root, const []);
    debugPrint('A11Y $screen: $interactive interactive nodes');
  }

  smokeTest('semantics: every control on the new screens has a label', (t) async {
    final handle = t.ensureSemantics();
    addTearDown(handle.dispose);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.onboarded, true);
    await prefs.remove(PrefsKeys.voiceAddBadgeSeen);
    await boot(t);
    final c = container(t);
    final bank = (await db.accounts.filter().nameEqualTo('Bank').findFirst())!;
    final cat = (await db.categorys.filter().typeEqualTo('expense').findFirst())!;
    await c.read(ledgerListProvider.notifier).addLedger(
        personName: 'Rahul', type: 'lent', amount: 5000, accountId: '${bank.id}', categoryId: '${cat.id}');
    await c.read(transactionListProvider.future);
    await c.read(ledgerListProvider.future);

    // Add transaction + type selector
    await push(t, '/add-transaction?type=expense');
    audit(t, 'Add transaction');
    for (final label in [en.expenseLabel, en.incomeLabel, en.transferLabel]) {
      expect(find.bySemanticsLabel(RegExp('^$label')), findsWidgets,
          reason: 'type selector option "$label" is announced with its label');
    }
    await back(t);

    // Configure page, autofill sheet, quick amounts sheet
    await go(t, '/more/settings/preferences/add-transaction');
    audit(t, 'Configure add transaction');
    await tapText(t, en.addSetAutofillRow);
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Autofill sheet');
    rootNavigatorKey.currentState!.pop();
    await settle(t);
    await tapText(t, en.addSetAmounts);
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Quick amounts sheet');
    rootNavigatorKey.currentState!.pop();
    await settle(t);

    // Import: preview and result
    final dir = await Directory.systemTemp.createTemp('v71a11y');
    final f = File('${dir.path}/a.csv')
      ..writeAsStringSync('date,name,amount,type,category,account\n'
          '2026-11-01,Lunch,150,expense,Food,Axis Card\n'
          'notadate,Bad,1,expense,Food,Cash\n');
    await push(t, '/more/data/import',
        extra: ImportFlowArgs(path: f.path, fileName: 'a.csv', sizeBytes: f.lengthSync()));
    final end = DateTime.now().add(const Duration(seconds: 30));
    while (c.read(importFlowProvider).step != ImportStep.preview && DateTime.now().isBefore(end)) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Import preview');
    await tapFinder(t, find.text(en.csvImpGuessedPill));
    audit(t, 'Import account sheet');
    rootNavigatorKey.currentState!.pop();
    await settle(t);
    await tapFinder(t, find.textContaining(RegExp(r'^Import \d+ rows?$')));
    final end2 = DateTime.now().add(const Duration(seconds: 30));
    while (c.read(importFlowProvider).step != ImportStep.result && DateTime.now().isBefore(end2)) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Import result');
    await back(t);

    // Linked transaction details (banner button) and edit page
    await go(t, '/history');
    await settle(t, const Duration(seconds: 1));
    await tapFinder(t, find.text('Lent to Rahul'));
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Linked details sheet');
    expect(find.bySemanticsLabel(RegExp('Show ledger entry')), findsWidgets);
    rootNavigatorKey.currentState!.pop();
    await settle(t);

    // + menu: Voice add tile (first in reading order) and Add menu settings
    await go(t, '/');
    for (var i = 0; i < 3 && find.text(en.scVoiceAddTitle).evaluate().isEmpty; i++) {
      final g = await t.startGesture(t.getCenter(find.byType(KuberNavFab).first));
      await settle(t, const Duration(milliseconds: 1200));
      await g.up();
      await settle(t);
    }
    await pumpUntil(t, find.text(en.scVoiceAddTitle));
    audit(t, '+ menu');
    expect(find.bySemanticsLabel(RegExp('^${en.scVoiceAddTitle}')), findsOneWidget,
        reason: 'Voice add tile has a label');
    rootNavigatorKey.currentState!.pop();
    await settle(t);
    await go(t, '/settings/add-menu');
    await settle(t, const Duration(seconds: 1));
    audit(t, 'Add menu settings');

    debugPrint('A11Y FINDINGS (${findings.length}):\n${findings.join('\n')}');
    expect(findings, isEmpty, reason: findings.join('\n'));
    expectNoErrors(t);
  });
}
