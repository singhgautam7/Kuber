import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/kuber_haptics.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/services/shake_service.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _CountingStore extends SharedPreferencesStorePlatform {
  int reads = 0;
  @override
  Future<Map<String, Object>> getAll() async {
    reads++;
    return {};
  }

  @override
  Future<bool> clear() async => true;
  @override
  Future<bool> remove(String key) async => true;
  @override
  Future<bool> setValue(String valueType, String key, Object value) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final vibrates = <Map<Object?, Object?>>[];
  final platform = <String>[];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    vibrates.clear();
    platform.clear();
    final m = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    m.setMockMethodCallHandler(const MethodChannel('com.grs.kuber/shake'), (c) async {
      if (c.method == 'vibrate') vibrates.add(c.arguments as Map<Object?, Object?>);
      return true;
    });
    m.setMockMethodCallHandler(SystemChannels.platform, (c) async {
      if (c.method == 'HapticFeedback.vibrate') platform.add(c.arguments as String);
      return null;
    });
    KuberHaptics.enabled = true;
    KuberHaptics.scrolling = false;
    KuberHaptics.reset();
  });
  tearDown(() => KuberHaptics.enabled = false);

  test('level table', () {
    expect(
      [for (final v in ShakeVibration.values) (v.name, v.ms, v.amp, v.fallbackMs)],
      [
        ('off', 0, 0, 0),
        ('light', 30, 110, 25),
        ('medium', 50, 200, 60),
        ('strong', 80, 255, 110),
      ],
    );
  });

  test('each level sends its ms / amp / fallbackMs', () async {
    for (final v in ShakeVibration.values.skip(1)) {
      KuberHaptics.shake(v);
    }
    await Future<void>.delayed(Duration.zero);
    expect(vibrates, [
      {'ms': 30, 'amp': 110, 'fallbackMs': 25},
      {'ms': 50, 'amp': 200, 'fallbackMs': 60},
      {'ms': 80, 'amp': 255, 'fallbackMs': 110},
    ]);
    expect(platform, isEmpty, reason: 'shake no longer uses HapticFeedback');
  });

  test('off fires nothing', () async {
    KuberHaptics.shake(ShakeVibration.off);
    await Future<void>.delayed(Duration.zero);
    expect(vibrates, isEmpty);
  });

  test('shake ignores the UI Haptics switch', () async {
    KuberHaptics.enabled = false;
    KuberHaptics.shake(ShakeVibration.medium);
    await Future<void>.delayed(Duration.zero);
    expect(vibrates, hasLength(1));
  });

  test('other haptics unchanged', () {
    KuberHaptics.tick();
    KuberHaptics.now = () => DateTime.now().add(const Duration(seconds: 1));
    KuberHaptics.longPress();
    KuberHaptics.now = () => DateTime.now().add(const Duration(seconds: 2));
    KuberHaptics.confirm();
    KuberHaptics.now = () => DateTime.now().add(const Duration(seconds: 3));
    KuberHaptics.reject();
    KuberHaptics.now = DateTime.now;
    expect(platform, [
      'HapticFeedbackType.selectionClick',
      'HapticFeedbackType.mediumImpact',
      'HapticFeedbackType.lightImpact',
      'HapticFeedbackType.heavyImpact',
    ]);
    expect(vibrates, isEmpty);
  });

  test('absent key is medium, stored level is read at boot, bad index clamps', () async {
    var p = await SharedPreferences.getInstance();
    expect(MotionBoot.fromPrefs(p).shakeVibration, ShakeVibration.medium);
    SharedPreferences.setMockInitialValues({PrefsKeys.shakeVibration: 3});
    p = await SharedPreferences.getInstance();
    expect(MotionBoot.fromPrefs(p).shakeVibration, ShakeVibration.strong);
    SharedPreferences.setMockInitialValues({PrefsKeys.shakeVibration: 99});
    p = await SharedPreferences.getInstance();
    expect(MotionBoot.fromPrefs(p).shakeVibration, ShakeVibration.strong);
  });

  test('set persists the level', () async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(shakeVibrationProvider), ShakeVibration.medium);
    await c.read(shakeVibrationProvider.notifier).set(ShakeVibration.light);
    expect(c.read(shakeVibrationProvider), ShakeVibration.light);
    final p = await SharedPreferences.getInstance();
    expect(p.getInt(PrefsKeys.shakeVibration), ShakeVibration.light.index);
  });

  test('reading the level on a shake never touches storage', () async {
    final store = _CountingStore();
    SharedPreferencesStorePlatform.instance = store;
    SharedPreferences.resetStatic();
    final c = ProviderContainer(overrides: [
      bootMotionProvider.overrideWithValue(
          const MotionBoot(shakeToAdd: true, shakeVibration: ShakeVibration.strong)),
    ]);
    addTearDown(c.dispose);
    store.reads = 0;
    for (var i = 0; i < 3; i++) {
      KuberHaptics.shake(c.read(shakeVibrationProvider));
    }
    await Future<void>.delayed(Duration.zero);
    expect(store.reads, 0);
    expect(vibrates, hasLength(3));
    expect(vibrates.first['amp'], 255);
  });
}
