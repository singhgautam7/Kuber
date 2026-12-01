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
import 'package:kuber/features/tags/data/tag.dart';
import 'package:kuber/features/tags/providers/tag_providers.dart';
import 'package:kuber/features/tags/widgets/tag_selector_bottom_sheet.dart';
import 'package:kuber/features/transactions/widgets/account_picker_sheet.dart';
import 'package:kuber/features/transactions/widgets/category_picker_sheet.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:kuber/shared/widgets/kuber_bottom_sheet.dart';

import '../../helpers/test_factories.dart';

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

// Phone-sized view (400 x 800 logical) with a 450 logical px keyboard.
const _keyboardTop = 800.0 - 450.0;

Future<void> _open(
  WidgetTester t,
  Widget Function(BuildContext) sheet, {
  bool keyboard = true,
}) async {
  t.view.physicalSize = const Size(800, 1600);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  final cats = [for (var i = 0; i < 30; i++) makeCategory(id: i + 1, name: 'Cat $i')];
  final accs = [for (var i = 0; i < 30; i++) makeAccount(id: i + 1, name: 'Acc $i')];
  final tags = [for (var i = 0; i < 30; i++) makeTag(id: i + 1, name: 'tag$i')];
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
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(const Locale('en')),
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              builder: sheet,
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  ));
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
  if (keyboard) {
    t.view.viewInsets = const FakeViewPadding(bottom: 900);
    await t.pumpAndSettle();
  }
}

void _searchAboveKeyboard(WidgetTester t) {
  final field = find.byType(TextField);
  expect(field, findsOneWidget);
  expect(t.getRect(field).bottom, lessThanOrEqualTo(_keyboardTop));
  expect(find.ancestor(of: field, matching: find.byType(KuberBottomSheet)),
      findsOneWidget);
}

void main() {
  testWidgets('category picker search stays above the keyboard', (t) async {
    int? picked;
    await _open(
      t,
      (_) => CategoryPickerSheet(
        selectedCategoryId: null,
        onSelected: (id) => picked = id,
      ),
    );
    _searchAboveKeyboard(t);
    await t.enterText(find.byType(TextField), 'Cat 0');
    await t.pumpAndSettle();
    await t.tap(find.descendant(of: find.byType(GridView), matching: find.text('Cat 0')));
    expect(picked, 1);
  });

  testWidgets('account picker search stays above the keyboard', (t) async {
    int? picked;
    await _open(
      t,
      (_) => AccountPickerSheet(
        selectedAccountId: null,
        onSelected: (id) => picked = id,
      ),
    );
    _searchAboveKeyboard(t);
    await t.tap(find.text('Acc 0'));
    expect(picked, 1);
  });

  testWidgets('tag selector search stays above the keyboard', (t) async {
    List<Tag>? done;
    await _open(
      t,
      (_) => TagSelectorBottomSheet(
        initialSelectedTags: const [],
        onDone: (v) => done = v,
      ),
    );
    _searchAboveKeyboard(t);
    await t.tap(find.text('#tag0'));
    await t.pump();
    await t.tap(find.text('Done'));
    expect(done?.map((e) => e.id), [1]);
  });

  testWidgets('KuberBottomSheet without pinned adds nothing under the header',
      (t) async {
    Widget sheet({Widget? pinned}) => MaterialApp(
          theme: AppTheme.light(const Locale('en')),
          home: Scaffold(
            body: KuberBottomSheet(
              title: 'T',
              pinned: pinned,
              child: const Text('body'),
            ),
          ),
        );
    await t.pumpWidget(sheet());
    final bodyTop = t.getTopLeft(find.text('body')).dy;
    final divider = t.getBottomLeft(find.byType(Divider)).dy;
    // Divider (1) then body padding top 4: nothing in between.
    expect(bodyTop - divider, 4);
    await t.pumpWidget(sheet(pinned: const SizedBox(height: 40)));
    expect(t.getTopLeft(find.text('body')).dy - bodyTop, 52);
  });
}
