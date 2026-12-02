import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/settings/widgets/settings_section.dart';
import 'package:kuber/shared/widgets/kuber_ink_well.dart';
import 'package:kuber/shared/widgets/kuber_list.dart';
import 'package:kuber/shared/widgets/kuber_menu.dart';

Widget _host(Widget child) => MaterialApp(
      theme: ThemeData(colorScheme: const ColorScheme.dark()),
      home: Scaffold(body: Center(child: child)),
    );

InkWell _ink(WidgetTester t, Finder under) => t.widget<InkWell>(
      find.descendant(of: under, matching: find.byType(InkWell)).first,
    );

void _expectShared(WidgetTester t, InkWell ink, BorderRadius? radius) {
  final cs = Theme.of(t.element(find.byType(Scaffold))).colorScheme;
  expect(ink.borderRadius, radius);
  final pressed = ink.overlayColor!.resolve({WidgetState.pressed});
  expect(pressed, kuberPressedLayer(cs).resolve({WidgetState.pressed}));
  expect(ink.overlayColor!.resolve({}), isNull);
}

void main() {
  testWidgets('KuberListRow: shared ink, 16 dp, callback fires', (t) async {
    var n = 0;
    await t.pumpWidget(_host(KuberListRow(title: 'Row', onTap: () => n++)));
    _expectShared(t, _ink(t, find.byType(KuberListRow)), KuberShape.largeR);
    await t.tap(find.text('Row'));
    expect(n, 1);
  });

  testWidgets('KuberCard: shared ink, card radius', (t) async {
    var n = 0;
    await t.pumpWidget(
        _host(KuberCard(onTap: () => n++, child: const Text('Card'))));
    _expectShared(t, _ink(t, find.byType(KuberCard)), KuberShape.cardR);
    await t.tap(find.text('Card'));
    expect(n, 1);
  });

  testWidgets('SettingsTile (settings row): shared ink, callback fires',
      (t) async {
    var n = 0;
    await t.pumpWidget(_host(SettingsTile(
        icon: Icons.settings, label: 'Setting', onTap: () => n++)));
    final ink = _ink(t, find.byType(SettingsTile));
    // 7.1.1: an inset row (4 dp, 16 dp corners) like the History row.
    _expectShared(t, ink, KuberShape.largeR);
    expect(ink.customBorder, isNotNull);
    await t.tap(find.text('Setting'));
    expect(n, 1);
  });

  testWidgets('Menu item: shared ink, 8 dp, pops with value', (t) async {
    String? picked;
    await t.pumpWidget(_host(Builder(
      builder: (context) => TextButton(
        onPressed: () async => picked = await showKuberMenu<String>(
          context: context,
          entries: const [KuberMenuEntry(value: 'a', label: 'Alpha')],
        ),
        child: const Text('open'),
      ),
    )));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    _expectShared(
        t,
        t.widget<InkWell>(find
            .ancestor(of: find.text('Alpha'), matching: find.byType(InkWell))
            .first),
        KuberShape.mediumR);
    await t.tap(find.text('Alpha'));
    await t.pumpAndSettle();
    expect(picked, 'a');
  });

  testWidgets('KuberInkWell on a decorated surface (home card pattern)',
      (t) async {
    var n = 0;
    await t.pumpWidget(_host(DecoratedBox(
      decoration: BoxDecoration(
          color: Colors.red.shade900, borderRadius: KuberShape.cardR),
      child: KuberInkWell(
        material: true,
        borderRadius: KuberShape.cardR,
        onTap: () => n++,
        child: const Padding(padding: EdgeInsets.all(16), child: Text('Home')),
      ),
    )));
    _expectShared(t, _ink(t, find.byType(KuberInkWell)), KuberShape.cardR);
    await t.tap(find.text('Home'));
    expect(n, 1);
  });

  // Regression guard: these surfaces must keep using the shared wrapper.
  test('audited surfaces use the shared ink wrapper', () {
    const files = [
      'lib/shared/widgets/kuber_list.dart',
      'lib/shared/widgets/kuber_option_card.dart',
      'lib/shared/widgets/kuber_expandable_card.dart',
      'lib/shared/widgets/kuber_menu.dart',
      'lib/shared/widgets/kuber_app_bar.dart',
      'lib/features/settings/widgets/settings_section.dart',
      'lib/features/settings/widgets/settings_widgets.dart',
      'lib/features/accounts/widgets/account_card.dart',
      'lib/features/loans/screens/loans_screen.dart',
      'lib/features/ledger/widgets/ledger_widgets.dart',
      'lib/features/more/screens/categories_screen.dart',
      'lib/features/dashboard/widgets/budget_snapshot_card.dart',
      'lib/features/dashboard/widgets/home_recurring_card.dart',
      'lib/features/dashboard/widgets/quick_add_widget.dart',
    ];
    for (final f in files) {
      final src = File(f).readAsStringSync();
      expect(RegExp(r'KuberInkWell[.(]').hasMatch(src), isTrue, reason: f);
      // No bare InkWell left in these (the Stadium pill in option card is
      // the one documented exception).
      if (!f.endsWith('kuber_option_card.dart')) {
        expect(RegExp(r'(?<![A-Za-z])InkWell\(').hasMatch(src), isFalse,
            reason: f);
      }
    }
  });
}
