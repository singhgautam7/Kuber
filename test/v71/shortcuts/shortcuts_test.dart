// v7.1.0 Part E: Voice add in the + menu, the core lock, Data shortcut, mic states.
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/motion.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/pro/home/shortcut_catalog.dart';
import 'package:kuber/features/quick_actions/data/add_action_catalog.dart';
import 'package:kuber/features/quick_actions/screens/configure_shortcuts_screen.dart';
import 'package:kuber/features/quick_actions/widgets/add_new_sheet.dart';
import 'package:kuber/features/quick_add/services/quick_add_voice_controller.dart';
import 'package:kuber/features/quick_add/widgets/quick_add_voice_overlay.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/transactions/providers/add_txn_prefs.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/isar_test_helper.dart';
import 'package:kuber/core/database/isar_service.dart';

Widget _app(ProviderContainer c, Widget home) => UncontrolledProviderScope(
      container: c,
      child: MaterialApp(
        theme: AppTheme.light(const Locale('en')),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

ProviderContainer _container({List<String>? menu, bool badgeSeen = false}) =>
    ProviderContainer(overrides: [
      bootMotionProvider
          .overrideWithValue(MotionBoot(voiceAddBadgeSeen: badgeSeen)),
      if (menu != null) addMenuActionsProvider.overrideWithValue(menu),
    ]);

Future<void> _openSheet(WidgetTester t, ProviderContainer c) async {
  t.view.physicalSize = const Size(400, 900);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  await t.pumpWidget(_app(
      c,
      Builder(
          builder: (ctx) => Scaffold(
              body: TextButton(
                  onPressed: () => showAddNewSheet(ctx),
                  child: const Text('open'))))));
  await t.tap(find.text('open'));
  await t.pump();
  await t.pump(const Duration(seconds: 1));
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('+ menu', () {
    testWidgets('Voice add and the core three show even with an empty list',
        (t) async {
      final c = _container(menu: const []);
      await _openSheet(t, c);
      expect(find.text('Voice add'), findsOneWidget);
      expect(find.text('Say it, Kuber fills in the rest'), findsOneWidget);
      for (final id in kCoreAddActions) {
        expect(find.text(addActionById(id)!.label), findsOneWidget);
      }
      await t.pumpAndSettle(const Duration(seconds: 6));
    });

    testWidgets('odd saved list: unknown and duplicate ids dropped', (t) async {
      final c = _container(menu: const ['nope', 'add_note', 'add_note']);
      await _openSheet(t, c);
      expect(find.text('Add Note'), findsOneWidget);
      expect(find.text('Voice add'), findsOneWidget);
      await t.pumpAndSettle(const Duration(seconds: 6));
    });

    testWidgets('Voice add is the last item and first for screen readers',
        (t) async {
      final c = _container(menu: kDefaultAddMenuActions);
      await _openSheet(t, c);
      expect(t.getTopLeft(find.text('Voice add')).dy,
          greaterThan(t.getTopLeft(find.text('Add Expense')).dy));
      final tile = find.ancestor(
          of: find.text('Voice add'),
          matching: find.byWidgetPredicate(
              (w) => w is Semantics && w.properties.sortKey != null));
      expect((tile.first.evaluate().single.widget as Semantics).properties.sortKey,
          const OrdinalSortKey(0));
      await t.pumpAndSettle(const Duration(seconds: 6));
    });

    testWidgets('New badge shows once, then not', (t) async {
      final c = _container(menu: kDefaultAddMenuActions);
      await _openSheet(t, c);
      expect(find.text('NEW'), findsOneWidget);
      await t.pumpAndSettle(const Duration(seconds: 6));
      await t.tapAt(const Offset(20, 20)); // scrim closes the sheet
      expect(c.read(voiceAddBadgeSeenProvider), isTrue);
      await t.pumpAndSettle();
      // Reopen: the flag is seen, so no badge.
      await t.tap(find.text('open'));
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      expect(find.text('NEW'), findsNothing);
      await t.pumpAndSettle(const Duration(seconds: 6));
    });
  });

  group('core lock', () {
    test('addMenuWithCore renders core even when storage lost it', () {
      expect(addMenuWithCore(const []), kCoreAddActions);
      expect(addMenuWithCore(const ['add_note', 'transfer']),
          [...kCoreAddActions, 'add_note']);
    });

    testWidgets('editor: core rows are locked, only extras can be removed',
        (t) async {
      t.view.physicalSize = const Size(400, 1200);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final c = _container(menu: const ['add_expense', 'add_note', 'add_loan']);
      await t.pumpWidget(_app(
          c, const ConfigureShortcutsScreen(kind: ConfigureKind.addMenu)));
      await t.pump();
      expect(find.text('Always here, can\'t be removed'), findsOneWidget);
      expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(4));
      // Remove buttons only for the two extras.
      expect(find.byIcon(Icons.remove_rounded), findsNWidgets(2));
      expect(find.text('YOUR ACTIONS · 2 OF 8'), findsOneWidget);
      // Add tab never offers the core three.
      await t.tap(find.text('Add actions'));
      await t.pump();
      expect(find.text('Add Expense'), findsNothing);
      expect(find.text('Add Recurring'), findsOneWidget);
    });
  });

  group('Data shortcut', () {
    test('in the catalog under Kuber signature, opens /more/data', () {
      final d = shortcutById('data')!;
      expect(d.label, 'Data');
      expect(d.route, '/more/data');
      expect(d.section, ShortcutSection.kuberSpecific);
      expect(d.icon, Icons.storage_rounded);
    });

    test('in the defaults; a saved list without it stays without it', () async {
      expect(kDefaultQuickActionShortcuts, contains('data'));
      SharedPreferences.setMockInitialValues({
        'quick_action_shortcuts': ['accounts', 'categories'],
      });
      final isar = await openTestIsar();
      final c = ProviderContainer(overrides: [isarProvider.overrideWithValue(isar)]);
      await c.read(settingsProvider.future);
      expect(c.read(quickActionShortcutsProvider), ['accounts', 'categories']);
      c.dispose();
      await closeAndCleanIsar(isar);
    });
  });

  group('mic states', () {
    Future<QuickAddVoiceController> show(WidgetTester t, void Function(QuickAddVoiceController) setup) async {
      final v = QuickAddVoiceController();
      setup(v);
      await t.pumpWidget(MaterialApp(
        theme: AppTheme.light(const Locale('en')),
        home: Scaffold(
          body: Stack(children: [
            QuickAddVoiceOverlay(
              controller: v,
              onStop: () {},
              onCancel: () {},
              onTypeInstead: () {},
              onRetry: () {},
              onAllowMic: () {},
              onOpenSettings: () {},
            ),
          ]),
        ),
      ));
      return v;
    }

    testWidgets('denied: Microphone is off + Allow microphone + Type instead',
        (t) async {
      await show(t, (v) => v.showPermission(MicPermission.denied));
      expect(find.text('Microphone is off'), findsOneWidget);
      expect(find.text('Kuber needs the microphone to hear you. You can still type it.'), findsOneWidget);
      expect(find.text('Allow microphone'), findsOneWidget);
      expect(find.text('Type instead'), findsOneWidget);
    });

    testWidgets('blocked: Open settings, no Allow microphone', (t) async {
      await show(t, (v) => v.showPermission(MicPermission.permanentlyDenied));
      expect(find.text('Microphone is blocked'), findsOneWidget);
      expect(find.text('Open settings'), findsOneWidget);
      expect(find.text('Allow microphone'), findsNothing);
      expect(find.text('Type instead'), findsOneWidget);
    });

    testWidgets('no speech engine: a clear state, not "No speech detected"',
        (t) async {
      await show(t, (v) {
        v.errorMessage.value = 'unavailable';
        v.state.value = VoiceState.error;
      });
      expect(find.text('Voice add isn’t available on this phone'), findsOneWidget);
      expect(find.textContaining('No speech detected'), findsNothing);
      expect(find.text('Type instead'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
    });
  });
}
