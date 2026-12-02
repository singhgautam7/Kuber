// Shake vibration intensity row: visibility, preview on pick, goldens.
//   flutter test --update-goldens test/v711/shake/shake_ui_test.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/database/seed_service.dart';
import 'package:kuber/core/motion/kuber_haptics.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/services/shake_service.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/screens/settings_pages.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';

late Isar _isar;
final _vibrates = <Map<Object?, Object?>>[];

ThemeData _light(ThemeVariant v) => AppTheme.light(const Locale('en'), v, null, true);
ThemeData _dark(ThemeVariant v, {bool pure = false}) =>
    AppTheme.dark(const Locale('en'), v, pure, null, true);

Future<ProviderContainer> _pump(
  WidgetTester t, {
  required bool on,
  ThemeData? theme,
  double scale = 1,
}) async {
  t.view.physicalSize = Size(360, scale > 1 ? 1600 : 900);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  final c = ProviderContainer(overrides: [
    isarProvider.overrideWithValue(_isar),
    bootMotionProvider.overrideWithValue(MotionBoot(shakeToAdd: on)),
  ]);
  addTearDown(c.dispose);
  await t.runAsync(() async {
    await SharedPreferences.getInstance();
    await c.read(settingsProvider.future);
  });
  await t.pumpWidget(UncontrolledProviderScope(
    container: c,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme ?? _light(ThemeVariant.signature),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: const AppPreferencesScreen(),
    ),
  ));
  await settleFonts(t);
  return c;
}

/// Runs as Android (the rows are Android only) and resets before the
/// framework checks its debug variables.
void androidTest(String name, Future<void> Function(WidgetTester) body) =>
    testWidgets(name, (t) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        await body(t);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

void main() {
  setUpAll(() async {
    await initialiseIsarForTests();
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    _isar = await openTestIsar();
    await SeedService().seedInitialData(_isar);
  });
  tearDownAll(() => closeAndCleanIsar(_isar)
      .timeout(const Duration(seconds: 3), onTimeout: () {}));

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    _vibrates.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('com.grs.kuber/shake'), (c) async {
      if (c.method == 'vibrate') _vibrates.add(c.arguments as Map<Object?, Object?>);
      return true;
    });
  });

  androidTest('intensity row only when Shake to add is on', (t) async {
    final c = await _pump(t, on: false);
    expect(find.text('Shake to add'), findsOneWidget);
    expect(find.text('Vibration intensity'), findsNothing);
    await t.runAsync(() => c.read(shakeToAddProvider.notifier).set(true));
    await t.pump();
    await t.pump(const Duration(seconds: 1)); // eases in
    expect(find.text('Vibration intensity'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    await t.runAsync(() => c.read(shakeToAddProvider.notifier).set(false));
    await t.pump();
    expect(find.text('Vibration intensity'), findsOneWidget); // still easing out
    await t.pump(const Duration(seconds: 1));
    expect(find.text('Vibration intensity'), findsNothing);
  });

  androidTest('picking a level saves it and plays a preview; Off is silent', (t) async {
    final c = await _pump(t, on: true);
    await t.tap(find.text('Vibration intensity'));
    await settleFonts(t);
    await t.tap(find.text('Strong'));
    await settleFonts(t);
    expect(c.read(shakeVibrationProvider), ShakeVibration.strong);
    expect(_vibrates, [
      {'ms': 80, 'amp': 255, 'fallbackMs': 110}
    ]);
    expect(find.text('Strong'), findsOneWidget);

    await t.tap(find.text('Vibration intensity'));
    await settleFonts(t);
    await t.tap(find.text('Off'));
    await settleFonts(t);
    expect(c.read(shakeVibrationProvider), ShakeVibration.off);
    expect(_vibrates, hasLength(1));
  });

  final looks = <String, (ThemeData Function(), double)>{
    'light': (() => _light(ThemeVariant.signature), 1),
    'dark': (() => _dark(ThemeVariant.signature), 1),
    'ember': (() => _light(ThemeVariant.ember), 1),
    'pure_black': (() => _dark(ThemeVariant.signature, pure: true), 1),
    'large': (() => _light(ThemeVariant.signature), 2),
  };
  for (final e in looks.entries) {
    androidTest('golden ${e.key}', (t) async {
      await _pump(t, on: true, theme: e.value.$1(), scale: e.value.$2);
      await t.pump(const Duration(seconds: 2));
      await expectLater(find.byType(MaterialApp),
          matchesGoldenFile('../../goldens/v711/shake/intensity_${e.key}.png'));
    });
  }
}
