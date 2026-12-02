// v7.1.1: bottom-sheet search fields are the shared KuberSearchPill (sheet mode).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/accounts/providers/account_provider.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/categories/data/category_group.dart';
import 'package:kuber/features/categories/providers/category_provider.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/widgets/currency_selector_sheet.dart';
import 'package:kuber/features/settings/widgets/language_picker_bottom_sheet.dart';
import 'package:kuber/features/tags/providers/tag_providers.dart';
import 'package:kuber/features/tags/widgets/tag_selector_bottom_sheet.dart';
import 'package:kuber/features/transactions/widgets/account_picker_sheet.dart';
import 'package:kuber/features/transactions/widgets/category_picker_sheet.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/app_icon_button.dart';
import 'package:kuber/shared/widgets/icon_picker_bottom_sheet.dart';
import 'package:kuber/shared/widgets/kuber_search_pill.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/test_factories.dart';

final _popScope = find.byWidgetPredicate((w) => w is PopScope);

class _Cats extends CategoryListNotifier {
  _Cats(this.list);
  final List<Category> list;
  @override
  Future<List<Category>> build() async => list;
}

class _Groups extends CategoryGroupListNotifier {
  @override
  Future<List<CategoryGroup>> build() async => [];
}

Future<void> _open(
  WidgetTester t,
  Widget Function(BuildContext, WidgetRef) sheet, {
  void Function(BuildContext, WidgetRef)? opener,
  ThemeData? theme,
  double scale = 1,
}) async {
  SharedPreferences.setMockInitialValues({});
  t.view.physicalSize = const Size(800, 1600);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  final cats = [for (var i = 0; i < 12; i++) makeCategory(id: i + 1, name: 'Cat $i')];
  final accs = [for (var i = 0; i < 12; i++) makeAccount(id: i + 1, name: 'Acc $i')];
  final tags = [for (var i = 0; i < 12; i++) makeTag(id: i + 1, name: 'tag$i')];
  await t.pumpWidget(ProviderScope(
    overrides: [
      formatterProvider.overrideWithValue(AppFormatter()),
      categoryListProvider.overrideWith(() => _Cats(cats)),
      categoryGroupListProvider.overrideWith(_Groups.new),
      accountListProvider.overrideWithValue(AsyncData(accs)),
      accountBalanceProvider.overrideWith((ref, id) async => 0),
      tagListProvider.overrideWith((ref) => Stream.value(tags)),
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: theme ?? AppTheme.light(const Locale('en')),
      builder: (ctx, child) => MediaQuery(
        data: MediaQuery.of(ctx).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Consumer(
        builder: (context, ref, _) => Scaffold(
          body: TextButton(
            onPressed: () => opener != null
                ? opener(context, ref)
                : showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    builder: (c) => sheet(c, ref),
                  ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  ));
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
}

Future<void> _typeAndClear(
  WidgetTester t, {
  required String query,
  required Finder shown,
  required Finder hidden,
}) async {
  final pill = find.byType(KuberSearchPill);
  expect(pill, findsOneWidget);
  // Sheet mode: static search icon, no back button, no PopScope inside the pill.
  expect(find.descendant(of: pill, matching: find.byIcon(Icons.search_rounded)), findsOneWidget);
  expect(find.descendant(of: pill, matching: find.byIcon(Icons.arrow_back_rounded)), findsNothing);
  expect(find.descendant(of: pill, matching: _popScope), findsNothing);
  expect(hidden, findsWidgets);
  await t.enterText(find.descendant(of: pill, matching: find.byType(TextField)), query);
  await t.pumpAndSettle();
  expect(shown, findsWidgets);
  expect(hidden, findsNothing);
  await t.tap(find.descendant(of: pill, matching: find.byIcon(Icons.close_rounded)));
  await t.pumpAndSettle();
  expect(hidden, findsWidgets);
}

Future<void> _backPopsSheet(WidgetTester t) async {
  await t.binding.handlePopRoute();
  await t.pumpAndSettle();
  expect(find.byType(KuberSearchPill), findsNothing);
}

void main() {
  testWidgets('category picker', (t) async {
    await _open(t, (_, __) => CategoryPickerSheet(selectedCategoryId: null, onSelected: (_) {}));
    await _typeAndClear(t, query: 'Cat 1', shown: find.text('Cat 1'), hidden: find.text('Cat 5'));
    await _backPopsSheet(t);
  });

  testWidgets('account picker', (t) async {
    await _open(t, (_, __) => AccountPickerSheet(selectedAccountId: null, onSelected: (_) {}));
    await _typeAndClear(t, query: 'Acc 1', shown: find.text('Acc 1'), hidden: find.text('Acc 5'));
    await _backPopsSheet(t);
  });

  testWidgets('tag selector', (t) async {
    await _open(t, (_, __) => TagSelectorBottomSheet(initialSelectedTags: const [], onDone: (_) {}));
    await _typeAndClear(t, query: 'tag1', shown: find.text('#tag1'), hidden: find.text('#tag5'));
    await _backPopsSheet(t);
  });

  testWidgets('currency selector', (t) async {
    await _open(t, (_, __) => const SizedBox(), opener: (c, ref) => showCurrencyPicker(
        context: c, ref: ref, currentCode: 'INR', onSelected: (_) {}));
    await _typeAndClear(t, query: 'kenya', shown: find.text('KES'), hidden: find.text('INR')); // INR: Suggested, always built
    await _backPopsSheet(t);
  });

  testWidgets('language picker', (t) async {
    await _open(t, (_, __) => const SizedBox(), opener: (c, ref) => showLanguagePicker(
        context: c, ref: ref, currentLocale: const Locale('en'), onSelected: (_) {}));
    await _typeAndClear(t, query: 'hindi', shown: find.textContaining('Hindi'), hidden: find.textContaining('Tamil'));
    await _backPopsSheet(t);
  });

  testWidgets('icon picker body', (t) async {
    await _open(t, (c, __) => IconPickerBody(
          iconKeys: const ['home', 'flight', 'car'],
          tags: const {'home': ['house'], 'flight': ['plane'], 'car': ['drive']},
          selected: null,
          onSelected: (_) {},
        ));
    final pill = find.byType(KuberSearchPill);
    expect(pill, findsOneWidget);
    expect(find.descendant(of: pill, matching: find.byType(AppIconButton)), findsNothing);
    await t.enterText(find.byType(TextField), 'plane');
    await t.pumpAndSettle();
    await t.pump(const Duration(milliseconds: 500));
    await t.tap(find.descendant(of: pill, matching: find.byIcon(Icons.close_rounded)));
    await t.pumpAndSettle();
  });

  testWidgets('pill sheet mode vs back mode', (t) async {
    final c = TextEditingController();
    await t.pumpWidget(MaterialApp(
      theme: AppTheme.light(const Locale('en')),
      home: Scaffold(
        body: Column(children: [
          KuberSearchPill(controller: c, hint: 'a', onChanged: (_) {}, autofocus: false),
          KuberSearchPill(controller: c, hint: 'b', onChanged: (_) {}, onClose: () {}, autofocus: false),
        ]),
      ),
    ));
    final sheet = find.byType(KuberSearchPill).first;
    final full = find.byType(KuberSearchPill).last;
    expect(find.descendant(of: sheet, matching: _popScope), findsNothing);
    expect(find.descendant(of: full, matching: _popScope), findsOneWidget);
    // The text sits at the same x in both modes.
    expect(
      t.getTopLeft(find.descendant(of: sheet, matching: find.byType(TextField))).dx,
      t.getTopLeft(find.descendant(of: full, matching: find.byType(TextField))).dx,
    );
  });

  group('category picker golden', () {
    setUpAll(loadGoldenFonts);
    final looks = <(String, ThemeData, double)>[
      ('signature_light', AppTheme.light(const Locale('en'), ThemeVariant.signature, null, true), 1),
      ('signature_dark', AppTheme.dark(const Locale('en'), ThemeVariant.signature, false, null, true), 1),
      ('pure_black', AppTheme.dark(const Locale('en'), ThemeVariant.signature, true, null, true), 1),
      ('font_2_0', AppTheme.light(const Locale('en'), ThemeVariant.signature, null, true), 2),
    ];
    for (final (name, theme, scale) in looks) {
      testWidgets(name, (t) async {
        await _open(t, (_, __) => CategoryPickerSheet(selectedCategoryId: null, onSelected: (_) {}),
            theme: theme, scale: scale);
        await t.enterText(find.byType(TextField), 'Cat 1');
        await t.pumpAndSettle();
        await settleFonts(t);
        await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../goldens/v711/sheets/category_picker_$name.png'));
      });
    }
  });
}
