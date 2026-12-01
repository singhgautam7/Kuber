import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/settings/widgets/settings_section.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';
import 'package:kuber/shared/widgets/kuber_list.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/accounts/widgets/account_card.dart';
import 'package:kuber/features/categories/providers/category_provider.dart';
import 'package:kuber/features/more/screens/about_screen.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/sms_import/data/sms_transaction.dart';
import 'package:kuber/features/sms_import/screens/sms_import_widgets.dart';
import 'package:kuber/features/sms_import/widgets/sms_badge.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/l10n/app_localizations.dart';

Widget host(Widget child, {ThemeData? theme, bool page = false}) => ProviderScope(
      overrides: ripple711Overrides,
      child: MaterialApp(
        theme: theme ?? AppTheme.dark(const Locale('en')),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: page ? child : Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );

final ripple711Overrides = [
  formatterProvider.overrideWithValue(AppFormatter()),
  privacyModeProvider.overrideWithValue(false),
  appVersionProvider.overrideWith((ref) async => '7.1.1'),
  accountMapProvider.overrideWith((ref) async => <int, Account>{}),
  categoryMapProvider.overrideWith((ref) async => {}),
];

/// The History look: inset 4 dp state layer with 16 dp corners.
void expectRow(WidgetTester t, Finder under) {
  final k = t.widget<KuberInkWell>(
      find.descendant(of: under, matching: find.byType(KuberInkWell)).first);
  expect(k.inset, KuberInkWell.rowInset);
  expect(k.inset, 4);
  expect(k.borderRadius, KuberShape.largeR);
}

void main() {
  testWidgets('SettingsTile in a group: inset row, callback fires', (t) async {
    var n = 0;
    await t.pumpWidget(host(KuberGroup(children: [
      SettingsTile(icon: Icons.info, label: 'Tile', onTap: () => n++),
    ])));
    expectRow(t, find.byType(SettingsTile));
    await t.tap(find.text('Tile'));
    expect(n, 1);
  });

  testWidgets('KuberGroupRow and KuberListRow: 16 dp, callback fires',
      (t) async {
    var n = 0;
    await t.pumpWidget(host(KuberGroup(children: [
      KuberGroupRow(
          icon: Icons.info, title: 'G', subtitle: 's', onTap: () => n++),
      KuberListRow(title: 'L', onTap: () => n++),
    ])));
    for (final f in [find.byType(KuberGroupRow), find.byType(KuberListRow)]) {
      final k = t.widget<KuberInkWell>(
          find.descendant(of: f, matching: find.byType(KuberInkWell)).first);
      expect(k.borderRadius, KuberShape.largeR);
    }
    await t.tap(find.text('G'));
    await t.tap(find.text('L'));
    expect(n, 2);
  });

  testWidgets('SmsBadge: ink inside the pill, callback fires', (t) async {
    var n = 0;
    await t.pumpWidget(host(SmsBadge(onTap: () => n++)));
    final k = t.widget<KuberInkWell>(find.byType(KuberInkWell));
    expect(k.material, isTrue);
    expect(k.borderRadius, KuberShape.fullR);
    await t.tap(find.text('SMS'));
    expect(n, 1);
  });

  testWidgets('AccountCard in a group: inset row, callback fires', (t) async {
    var n = 0;
    final a = Account()
      ..name = 'Savings'
      ..type = 'bank';
    await t.pumpWidget(host(KuberGroup(children: [
      AccountCard(account: a, balance: 100, isDefault: false, onTap: () => n++),
    ])));
    expectRow(t, find.byType(AccountCard));
    await t.tap(find.text('Savings'));
    expect(n, 1);
  });

  testWidgets('SmsImportCard in a group: inset row, callbacks fire',
      (t) async {
    var n = 0, l = 0;
    final sms = SmsTransaction()
      ..rawSms = 'x'
      ..senderId = 'HDFCBK'
      ..rawSmsHash = 'h'
      ..parsedDate = DateTime(2026, 1, 1)
      ..smsDate = DateTime(2026, 1, 1)
      ..parsedAmount = 10
      ..parsedType = 'expense'
      ..parsedMerchant = 'Cafe'
      ..reviewStatus = 'unreviewed';
    await t.pumpWidget(host(KuberGroup(children: [
      SmsImportCard(sms: sms, onTap: () => n++, onLongPress: () => l++),
    ])));
    await t.pump();
    expectRow(t, find.byType(SmsImportCard));
    await t.tap(find.text('Cafe'));
    await t.longPress(find.text('Cafe'));
    expect([n, l], [1, 1]);
  });

  testWidgets('About bottom buttons: Settings rows, inset, callback fires',
      (t) async {
    t.view.physicalSize = const Size(400, 4000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(host(const AboutScreen(), page: true));
    await t.pump();
    final tiles = find.byType(SettingsTile, skipOffstage: false);
    expect(tiles, findsNWidgets(5));
    expectRow(t, tiles.first);
    expect(find.text('Send feedback', skipOffstage: false), findsOneWidget);
  });
}
