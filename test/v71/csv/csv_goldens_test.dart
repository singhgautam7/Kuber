// CSV import goldens (v71.C2). Regenerate after an approved change:
//   flutter test --update-goldens test/v71/csv/csv_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/settings/import/csv_import_core.dart';
import 'package:kuber/features/settings/import/csv_import_engine.dart';
import 'package:kuber/features/settings/import/import_flow_controller.dart';
import 'package:kuber/features/settings/import/import_sheets.dart';
import 'package:kuber/features/settings/import/import_views.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';

class _Fixed extends ImportFlowNotifier {
  final ImportFlowState s;
  _Fixed(this.s);
  @override
  ImportFlowState build() => s;
}

ImportFlowState _state(String step) {
  final rows = StringBuffer('date,name,amount,type,category,account,notes\n');
  for (var i = 0; i < 40; i++) {
    rows.writeln('2026-0${1 + i % 9}-1${i % 9},Item $i,${100 + i},'
        '${i % 7 == 0 ? 'income' : 'expense'},${i % 2 == 0 ? 'Food' : 'Rent'},'
        '${i % 3 == 0 ? 'SBI Card Elite' : i % 3 == 1 ? 'Cash' : 'HDFC Savings'},n');
  }
  for (var i = 0; i < 9; i++) {
    rows.writeln('soon-$i,Bad $i,10,expense,Food,Cash,n');
  }
  rows.writeln('2026-05-05,Bad,abc,expense,Food,Cash,n');
  rows.writeln('2026-05-05,Bad,5,spend,Food,Cash,n');
  var parsed = parseCsvForImport(rows.toString());
  if (step == 'all_failed') {
    parsed = parseCsvForImport('date,name,amount,type,account\n'
        'x,a,1,expense,Cash\ny,b,1,expense,Cash\n');
  }
  AccountPlan ap(String n, AccountKind k, int r,
          {bool guessed = false, String? word, int? match, bool auto = false}) =>
      AccountPlan(
          key: n.toLowerCase(),
          name: n,
          rows: r,
          kind: k,
          guessed: guessed,
          guessWord: word,
          matchId: match,
          matchName: match == null ? null : n,
          autoMatched: auto);
  final plan = ImportPlan(
    parsed: parsed,
    accounts: [
      ap('SBI Card Elite', AccountKind.creditCard, 14, guessed: true, word: 'Card'),
      ap('Cash', AccountKind.cash, 13, match: 1, auto: true),
      ap('HDFC Savings', AccountKind.bank, 13, guessed: true),
    ],
    existingAccounts: const [],
    savedKeys: const {},
    newCategories: const ['Rent'],
    existingCategories: 1,
    newTags: 0,
    existingTags: 0,
    clean: false,
  );
  final base = ImportFlowState(
    fileName: 'kuber_export_2026_11_24.csv',
    sizeBytes: 482000,
    parsed: parsed,
    plan: plan,
  );
  final failed = parsed.failed.toList();
  switch (step) {
    case 'progress':
      return base.copyWith(
        step: ImportStep.progress,
        startedAt: DateTime.now().subtract(const Duration(seconds: 8)),
        progress: const ImportProgress(
            done: 2840, total: 6500, imported: 2790, duplicates: 12, failed: 38),
      );
    case 'result':
      return base.copyWith(
        step: ImportStep.result,
        outcome: ImportOutcome(imported: 40, duplicates: 0, failed: failed),
      );
    case 'all_failed':
      return base.copyWith(
        step: ImportStep.result,
        outcome: ImportOutcome(
            imported: 0, duplicates: 0, failed: parsed.failed.toList()),
      );
    default:
      return base.copyWith(step: ImportStep.preview);
  }
}

void main() {
  setUpAll(() async {
    await loadGoldenFonts();
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();
  });
  const en = Locale('en');
  final themes = <String, (ThemeData Function(), double)>{
    'signature_light': (() => AppTheme.light(en), 1.0),
    'signature_dark': (() => AppTheme.dark(en), 1.0),
    'ember_light': (() => AppTheme.light(en, ThemeVariant.ember), 1.0),
    'pure_black': (() => AppTheme.dark(en, ThemeVariant.signature, true), 1.0),
    'largest_font': (() => AppTheme.light(en), 2.0),
  };

  for (final e in themes.entries) {
    for (final name in ['preview', 'account_sheet', 'progress', 'result', 'all_failed']) {
      testWidgets('${e.key} · $name', (t) async {
        t.view.physicalSize = Size(360, e.value.$2 > 1 ? 1200 : 800);
        t.view.devicePixelRatio = 1;
        addTearDown(t.view.reset);
        final st = _state(name == 'account_sheet' ? 'preview' : name);
        await t.pumpWidget(ProviderScope(
          overrides: [
            importFlowProvider.overrideWith(() => _Fixed(st)),
            formatterProvider.overrideWithValue(AppFormatter()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: e.value.$1(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (c, child) => MediaQuery(
              data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(e.value.$2)),
              child: child!,
            ),
            home: Consumer(
              builder: (c, ref, _) => ImportFlowView(
                state: ref.watch(importFlowProvider),
                actions: ImportFlowActions(
                  onCancel: () {},
                  onImport: () {},
                  onStop: () {},
                  onHistory: () {},
                  onDone: () {},
                  onChooseAnother: () {},
                  onDownloadTemplate: () {},
                  onDownloadFailed: () {},
                  onSkipChanged: (_) {},
                ),
              ),
            ),
          ),
        ));
        await t.pump(const Duration(milliseconds: 1500));
        if (name == 'account_sheet') {
          final ctx = t.element(find.byType(ImportFlowView));
          showImportAccountSheet(ctx, 'sbi card elite');
          await t.pump();
        }
        await t.pump(const Duration(milliseconds: 1500));
        await t.pump(const Duration(milliseconds: 1500));
        await expectLater(find.byType(MaterialApp),
            matchesGoldenFile('../../goldens/v71/csv/${e.key}_$name.png'));
      });
    }
  }
}
