// v7.1.0 Part D goldens: details sheet per source, why sheet, History rows
// (link icon, nameless row) in Signature light and dark, Ember, Pure black and
// at the largest font.
//   flutter test --update-goldens test/v71/linked/linked_goldens_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/formatters.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/ledger/providers/ledger_provider.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/recurring/providers/recurring_provider.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/features/transactions/widgets/linked/linked_source.dart';
import 'package:kuber/features/transactions/widgets/transaction_row.dart';
import 'package:kuber/shared/widgets/transaction_detail_sheet.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/test_factories.dart';
import 'linked_harness.dart';

const _phone = Size(412, 892);
const _small = Size(360, 780);

Future<void> _sheet(WidgetTester t, Transaction txn, String name,
    {ThemeData? theme, double scale = 1, Size size = _phone}) async {
  final id = await t.runAsync(() => putTxn(txn));
  txn.id = id!;
  await pumpLinked(
    t,
    Consumer(
      builder: (context, ref, _) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () => showTransactionDetailSheet(context, ref, txn),
            child: const Text('open'),
          ),
        ),
      ),
    ),
    theme: theme,
    scale: scale,
    size: size,
  );
  await t.tap(find.text('open'));
  await settle(t);
  await settleFonts(t);
  await expectLater(find.byType(MaterialApp),
      matchesGoldenFile('../../goldens/v71/linked/$name.png'));
}

Future<void> _why(WidgetTester t, Transaction txn, String name,
    {ThemeData? theme, double scale = 1, Size size = _phone}) async {
  final c = await pumpLinked(
    t,
    Consumer(
      builder: (context, ref, _) => Scaffold(
        body: Center(
          child: TextButton(
            onPressed: () => showLinkedWhySheet(
              context,
              ref,
              ref.read(linkedLookupProvider).infoFor(txn).requireValue!,
              field: 'Amount',
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ),
    theme: theme,
    scale: scale,
    size: size,
  );
  await t.runAsync(() => c.read(ledgerListProvider.future));
  await t.tap(find.text('open'));
  await settle(t);
  await settleFonts(t);
  await expectLater(find.byType(MaterialApp),
      matchesGoldenFile('../../goldens/v71/linked/$name.png'));
}

Future<void> _rows(WidgetTester t, String name,
    {ThemeData? theme, double scale = 1, Size size = _phone}) async {
  final hdfc = makeAccount(id: 1, name: 'HDFC Bank');
  final dining = makeCategory(id: 5, name: 'Dining');
  final c = ProviderContainer(overrides: [
    isarProvider.overrideWithValue(linkedIsar),
    loanListProvider.overrideWith(FakeLoans.new),
    investmentListProvider.overrideWith(FakeInvs.new),
    recurringListProvider.overrideWith(FakeRules.new),
  ]);
  await pumpLinked(
    t,
    Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: TransactionDayCard(
          transactions: [
            makeTransaction(id: 1, name: 'Tea with Ravi', amount: 80, categoryId: '5', createdAt: DateTime(2026, 11, 5, 10)),
            loanTxn()..id = 2,
            makeTransaction(id: 3, name: '', amount: 627, categoryId: '5', createdAt: DateTime(2026, 11, 5, 8)),
            lentTxn()..id = 4,
            makeTransaction(id: 5, name: '', amount: 1500, categoryId: '99', createdAt: DateTime(2026, 11, 5, 7)),
          ],
          onDelete: (_) {},
          onTap: (_) {},
          onEdit: (_) {},
          formatter: AppFormatter(),
          categoryMap: {5: dining},
          accountMap: {1: hdfc},
        ),
      ),
    ),
    container: c,
    theme: theme,
    scale: scale,
    size: size,
  );
  await settle(t);
  await settleFonts(t);
  await expectLater(find.byType(MaterialApp),
      matchesGoldenFile('../../goldens/v71/linked/$name.png'));
}

void main() {
  setUpAll(() async {
    await linkedSetUpAll();
    await loadGoldenFonts();
  });
  setUp(linkedSetUp);
  tearDown(linkedTearDown);

  final dark = linkedTheme(b: Brightness.dark);
  final ember = linkedTheme(v: ThemeVariant.ember);
  final pure = linkedTheme(b: Brightness.dark, pureBlack: true);

  testWidgets('sheet loan light', (t) => _sheet(t, loanTxn(), 'sheet_loan_light'));
  testWidgets('sheet ledger light', (t) => _sheet(t, lentTxn(), 'sheet_ledger_light'));
  testWidgets('sheet investment light', (t) => _sheet(t, invTxn(), 'sheet_investment_light'));
  testWidgets('sheet loan dark', (t) => _sheet(t, loanTxn(), 'sheet_loan_dark', theme: dark));
  testWidgets('sheet loan ember', (t) => _sheet(t, loanTxn(), 'sheet_loan_ember', theme: ember));
  testWidgets('sheet loan pure black', (t) => _sheet(t, loanTxn(), 'sheet_loan_pureblack', theme: pure));
  testWidgets('sheet investment largest font',
      (t) => _sheet(t, invTxn(), 'sheet_investment_large', scale: 2, size: _small));

  testWidgets('why light', (t) => _why(t, loanTxn(), 'why_loan_light'));
  testWidgets('why dark', (t) => _why(t, lentTxn(), 'why_ledger_dark', theme: dark));
  testWidgets('why largest font',
      (t) => _why(t, invTxn(), 'why_investment_large', scale: 2, size: _small));

  testWidgets('rows light', (t) => _rows(t, 'rows_light'));
  testWidgets('rows dark', (t) => _rows(t, 'rows_dark', theme: dark));
  testWidgets('rows ember', (t) => _rows(t, 'rows_ember', theme: ember));
  testWidgets('rows pure black', (t) => _rows(t, 'rows_pureblack', theme: pure));
  testWidgets('rows largest font',
      (t) => _rows(t, 'rows_large', scale: 2, size: _small));
}
