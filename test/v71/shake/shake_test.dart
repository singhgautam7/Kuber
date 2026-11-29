import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/router/app_router.dart';
import 'package:kuber/core/services/shake_service.dart';
import 'package:kuber/core/utils/prefs_keys.dart';
import 'package:kuber/features/auth/providers/auth_provider.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

late ProviderContainer _c;
late GoRouter _router;

Future<void> _pump(WidgetTester t, {bool on = true}) async {
  _router = GoRouter(navigatorKey: rootNavigatorKey, routes: [
    GoRoute(
        path: '/',
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, __) => Builder(
            builder: (c) => TextButton(
                onPressed: () => showModalBottomSheet(
                    context: c, builder: (_) => const Text('sheet')),
                child: const Text('home')))),
    GoRoute(
        path: '/add-transaction',
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, __) => const Text('add')),
  ]);
  _c = ProviderContainer(overrides: [
    bootMotionProvider.overrideWithValue(MotionBoot(shakeToAdd: on)),
    routerProvider.overrideWithValue(_router),
    authProvider.overrideWith((ref) => _FakeAuth(ref)),
  ]);
  await t.pumpWidget(UncontrolledProviderScope(
    container: _c,
    child: MaterialApp.router(
      routerConfig: _router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    ),
  ));
}

class _FakeAuth extends AuthNotifier {
  _FakeAuth(super.ref);
  void lock() => state = true;
}

void _shake() => handleShake(_c.read(_probe));
final _probe = Provider<Ref>((ref) => ref);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('default off, boot read seeds the setting', () async {
    final prefs = await SharedPreferences.getInstance();
    expect(MotionBoot.fromPrefs(prefs).shakeToAdd, false);
    SharedPreferences.setMockInitialValues({PrefsKeys.shakeToAdd: true});
    final p2 = await SharedPreferences.getInstance();
    expect(MotionBoot.fromPrefs(p2).shakeToAdd, true);
  });

  test('switching on persists', () async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(shakeToAddProvider), false);
    await c.read(shakeToAddProvider.notifier).set(true);
    expect(c.read(shakeToAddProvider), true);
    final p = await SharedPreferences.getInstance();
    expect(p.getBool(PrefsKeys.shakeToAdd), true);
  });

  testWidgets('shake opens Add transaction', (t) async {
    await _pump(t);
    _shake();
    await t.pumpAndSettle();
    expect(find.text('add'), findsOneWidget);
    // Already on Add transaction: no second push.
    _shake();
    await t.pumpAndSettle();
    _router.pop();
    await t.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('off does nothing', (t) async {
    await _pump(t, on: false);
    _shake();
    await t.pumpAndSettle();
    expect(find.text('add'), findsNothing);
  });

  testWidgets('sheet open does nothing', (t) async {
    await _pump(t);
    await t.tap(find.text('home'));
    await t.pumpAndSettle();
    expect(find.text('sheet'), findsOneWidget);
    _shake();
    await t.pumpAndSettle();
    expect(find.text('add'), findsNothing);
  });

  testWidgets('locked does nothing', (t) async {
    await _pump(t);
    (_c.read(authProvider.notifier) as _FakeAuth).lock();
    _shake();
    await t.pumpAndSettle();
    expect(find.text('add'), findsNothing);
  });

  test('row hidden off Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(shakeSupported, false);
    debugDefaultTargetPlatformOverride = null;
    expect(shakeSupported, true);
  });
}
