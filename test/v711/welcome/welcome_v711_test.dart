// v7.1.1 welcome: nav bar on AppButton, Signature tools list (Custom
// dashboards), goldens of the final frame.
//   flutter test --update-goldens test/v711/welcome/welcome_v711_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/motion/motion_level.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/onboarding/widgets/onboarding_nav_bar.dart';
import 'package:kuber/features/why_kuber/widgets/page_features.dart';
import 'package:kuber/features/why_kuber/widgets/why_kuber_page.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/app_button.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';

late Isar _isar;
final _l = lookupAppLocalizations(const Locale('en'));

Widget _app(Widget home, {ThemeData? theme, MotionLevel? level, double scale = 1}) {
  Widget h = home;
  if (level != null) h = MotionScope(level: level, systemOff: false, child: h);
  return ProviderScope(
    overrides: [isarProvider.overrideWithValue(_isar)],
    child: MaterialApp(
      theme: theme ?? AppTheme.light(const Locale('en')),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Scaffold(body: SingleChildScrollView(child: Center(child: h))),
    ),
  );
}

Widget _page({bool played = false, bool active = true}) =>
    FeaturesPage(PageArgs(active, played, null, null));

void main() {
  setUpAll(() async {
    await initialiseIsarForTests();
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    _isar = await openTestIsar();
  });
  tearDownAll(() => closeAndCleanIsar(_isar));

  testWidgets('nav bar is AppButton with the same labels and callbacks', (t) async {
    var next = 0, back = 0;
    await t.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: OnboardingNavBar(
          currentPage: 1,
          onPrimary: () => next++,
          onBack: () => back++,
          primaryLabel: 'Next',
        ),
      ),
    ));
    await t.pump(const Duration(milliseconds: 400));
    expect(find.byType(AppButton), findsNWidgets(2));
    expect(find.text('Next'), findsOneWidget);
    expect(find.text(_l.v711WelcomeBack), findsOneWidget);
    await t.tap(find.text('Next'));
    await t.tap(find.text(_l.v711WelcomeBack));
    expect([next, back], [1, 1]);
  });

  testWidgets('AppButton defaults are unchanged', (t) async {
    await t.pumpWidget(MaterialApp(
      home: Scaffold(body: AppButton(label: 'Plain', onPressed: () {})),
    ));
    final text = t.widget<Text>(find.text('Plain'));
    expect(text.overflow, TextOverflow.ellipsis);
    expect(find.byType(FittedBox), findsNothing);
  });

  testWidgets('Signature tools: Custom dashboards, no Reminders; tap replays', (t) async {
    await t.binding.setSurfaceSize(const Size(411, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(_app(_page()));
    await t.pump(const Duration(seconds: 1));
    expect(find.text(_l.trialFeatDash), findsOneWidget);
    expect(find.text(_l.v711WelcomeDashLine), findsOneWidget);
    expect(find.text(_l.homeV33P5Rem), findsNothing);
    expect(find.byType(KuberInkWell), findsNWidgets(6)); // 5 rows + stage
    // Run to the end, then tap the last row: slot replays (opacity of its
    // vignette is no longer the rest state, no exception).
    await t.pump(const Duration(seconds: 16));
    await t.tap(find.text(_l.trialFeatDash));
    await t.pump(const Duration(milliseconds: 600));
    expect(t.takeException(), isNull);
    await t.pump(const Duration(seconds: 4));
  });

  testWidgets('motion Off shows the final frame (rest icons incl. dashboards)', (t) async {
    await t.binding.setSurfaceSize(const Size(411, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(_app(_page(), level: MotionLevel.off));
    await t.pump();
    expect(find.byIcon(Icons.dashboard_customize_rounded), findsNWidgets(2));
    expect(find.byIcon(Icons.notifications_rounded), findsNothing);
  });

  for (final c in [
    ('light', AppTheme.light(const Locale('en')), 1.0),
    ('dark', AppTheme.dark(const Locale('en')), 1.0),
    ('ember', AppTheme.light(const Locale('en'), ThemeVariant.ember), 1.0),
    ('pureblack', AppTheme.dark(const Locale('en'), ThemeVariant.signature, true), 1.0),
    ('font2', AppTheme.light(const Locale('en')), 2.0),
  ]) {
    testWidgets('golden signature tools ${c.$1}', (t) async {
      await t.binding.setSurfaceSize(const Size(411, 1100));
      addTearDown(() => t.binding.setSurfaceSize(null));
      await t.pumpWidget(_app(_page(played: true), theme: c.$2, level: MotionLevel.off, scale: c.$3));
      await t.pump();
      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('../../goldens/v711/welcome/signature_tools_${c.$1}.png'),
      );
    });
  }
}
