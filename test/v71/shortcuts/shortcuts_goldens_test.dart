// v7.1.0 Part E goldens: + menu with Voice add (badge on), Add menu settings,
// the mic off / blocked / unavailable states, Quick actions with Data.
// Looks: Signature light and dark, Ember, Pure black, largest font.
//   flutter test --update-goldens test/v71/shortcuts/shortcuts_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/database/seed_service.dart';
import 'package:kuber/core/motion/motion.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/quick_actions/screens/configure_shortcuts_screen.dart';
import 'package:kuber/features/quick_actions/widgets/add_new_sheet.dart';
import 'package:kuber/features/quick_actions/widgets/quick_actions_sheet.dart';
import 'package:kuber/features/quick_add/services/quick_add_voice_controller.dart';
import 'package:kuber/features/quick_add/widgets/quick_add_voice_overlay.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v, null, true);
ThemeData _dark(ThemeVariant v, {bool black = false}) =>
    AppTheme.dark(const Locale('en'), v, black, null, true);

late Isar _isar;

Widget _voice(void Function(QuickAddVoiceController) setup) {
  final v = QuickAddVoiceController();
  setup(v);
  return Scaffold(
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
  );
}

Widget _opener(Future<void> Function(BuildContext) open) => Builder(
      builder: (ctx) => Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: Center(child: TextButton(onPressed: () => open(ctx), child: const Text('open'))),
      ),
    );

void main() {
  setUpAll(() async {
    await initialiseIsarForTests();
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    _isar = await openTestIsar();
    await SeedService().seedInitialData(_isar);
  });
  tearDownAll(() => closeAndCleanIsar(_isar).timeout(const Duration(seconds: 3), onTimeout: () {}));

  final looks = <(String, ThemeData Function(), double)>[
    ('signature_light', () => _light(ThemeVariant.signature), 1),
    ('signature_dark', () => _dark(ThemeVariant.signature), 1),
    ('ember_light', () => _light(ThemeVariant.ember), 1),
    ('pure_black', () => _dark(ThemeVariant.signature, black: true), 1),
    ('largest_font', () => _light(ThemeVariant.signature), 2),
  ];
  // name, page, tap 'open' first
  final states = <(String, Widget Function(), bool)>[
    ('plus_menu_voice_badge', () => _opener(showAddNewSheet), true),
    ('add_menu_settings', () => const ConfigureShortcutsScreen(kind: ConfigureKind.addMenu), false),
    ('mic_off', () => _voice((v) => v.showPermission(MicPermission.denied)), false),
    ('mic_blocked', () => _voice((v) => v.showPermission(MicPermission.permanentlyDenied)), false),
    ('mic_unavailable', () => _voice((v) {
          v.errorMessage.value = 'unavailable';
          v.state.value = VoiceState.error;
        }), false),
    ('quick_actions_data', () => _opener(showQuickActionsSheet), true),
  ];

  for (final (look, theme, scale) in looks) {
    for (final (name, page, open) in states) {
      testWidgets('shortcuts $name · $look', (t) async {
        t.view.physicalSize = const Size(360, 780);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        final c = ProviderContainer(overrides: [
          isarProvider.overrideWithValue(_isar),
          bootMotionProvider.overrideWithValue(const MotionBoot()),
          addMenuActionsProvider.overrideWithValue(
              const ['add_expense', 'add_income', 'transfer', 'add_note', 'add_recurring', 'add_loan']),
          quickActionShortcutsProvider.overrideWithValue(kDefaultQuickActionShortcuts),
        ]);
        await t.runAsync(() async {
          await SharedPreferences.getInstance();
          await c.read(settingsProvider.future);
        });
        await t.pumpWidget(UncontrolledProviderScope(
          container: c,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: theme(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (ctx, child) => MediaQuery(
              data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: page(),
          ),
        ));
        await settleFonts(t);
        if (open) {
          await t.tap(find.text('open'));
          await t.pump();
          // Past the sheet; the ring starts at 250 ms and is mid-breath at 700 ms.
          await t.pump(const Duration(milliseconds: 700));
        } else {
          await t.pump(const Duration(seconds: 1));
        }
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../../goldens/v71/shortcuts/${name}_$look.png'));
        await t.pumpAndSettle(const Duration(seconds: 6));
        await t.pumpWidget(const SizedBox());
        c.dispose();
        await settleFonts(t);
      });
    }
  }
}
