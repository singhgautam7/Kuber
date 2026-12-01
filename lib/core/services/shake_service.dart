import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../main.dart' show onOpenBatchReadyProvider;
import '../motion/kuber_haptics.dart';
import '../motion/motion_level.dart';
import '../router/app_router.dart';
import '../utils/prefs_keys.dart';

/// Shake to add transaction: Android only (the accelerometer listener lives in
/// MainActivity and runs only while the setting is on and the app is resumed).
bool get shakeSupported =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

const _channel = MethodChannel('com.grs.kuber/shake');

/// The setting. Seeded once at boot ([MotionBoot]), never read on demand.
class ShakeToAddNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(bootMotionProvider).shakeToAdd;

  Future<void> set(bool on) async {
    if (on == state) return;
    state = on;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(PrefsKeys.shakeToAdd, on);
    } catch (e) {
      debugPrint('Kuber: shake to add not saved: $e');
    }
  }
}

final shakeToAddProvider =
    NotifierProvider<ShakeToAddNotifier, bool>(ShakeToAddNotifier.new);

/// Vibration strength of the shake. Seeded once at boot ([MotionBoot]).
class ShakeVibrationNotifier extends Notifier<ShakeVibration> {
  @override
  ShakeVibration build() => ref.watch(bootMotionProvider).shakeVibration;

  Future<void> set(ShakeVibration level) async {
    if (level == state) return;
    state = level;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setInt(PrefsKeys.shakeVibration, level.index);
    } catch (e) {
      debugPrint('Kuber: shake vibration not saved: $e');
    }
  }
}

final shakeVibrationProvider =
    NotifierProvider<ShakeVibrationNotifier, ShakeVibration>(
        ShakeVibrationNotifier.new);

/// Watch this once in the app root. Does nothing until the on-open batch is
/// ready, then tells native to listen (or not) and opens Add transaction on a
/// shake.
final shakeServiceProvider = Provider<void>((ref) {
  if (!shakeSupported || !ref.watch(onOpenBatchReadyProvider)) return;
  final on = ref.watch(shakeToAddProvider);
  _channel.setMethodCallHandler((call) async {
    if (call.method == 'shake') handleShake(ref);
  });
  _channel.invokeMethod<void>('setEnabled', on).catchError((_) {});
  ref.onDispose(() => _channel.setMethodCallHandler(null));
});

/// A shake arrived. Opens Add transaction unless the user is somewhere a
/// jump would be wrong.
@visibleForTesting
void handleShake(Ref ref) {
  if (!ref.read(shakeToAddProvider) || ref.read(authProvider)) return;
  final nav = rootNavigatorKey.currentState;
  if (nav == null) return;
  // Top route must be a page: a sheet or dialog is a PopupRoute.
  Route<dynamic>? top;
  nav.popUntil((r) {
    top = r;
    return true;
  });
  if (top is! PageRoute) return;
  final router = ref.read(routerProvider);
  final path = router.routerDelegate.currentConfiguration.last.matchedLocation;
  if (path == '/add-transaction' ||
      path.startsWith('/onboarding') ||
      path.startsWith('/tutorial') ||
      path.startsWith('/tour')) {
    return;
  }
  KuberHaptics.shake(ref.read(shakeVibrationProvider));
  router.push('/add-transaction');
}
