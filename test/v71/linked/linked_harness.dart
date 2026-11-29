// Shared setup for the v7.1.0 linked-transaction tests: a real temporary Isar
// (seeded categories, one account, the ledger entries below), fake loan and
// investment lists, and a MaterialApp with the Kuber theme.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:kuber/core/database/isar_service.dart';
import 'package:kuber/core/database/seed_service.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/investments/data/investment.dart';
import 'package:kuber/features/investments/providers/investment_provider.dart';
import 'package:kuber/features/ledger/data/ledger.dart';
import 'package:kuber/features/loans/data/loan.dart';
import 'package:kuber/features/loans/providers/loan_provider.dart';
import 'package:kuber/features/recurring/data/recurring_rule.dart';
import 'package:kuber/features/recurring/providers/recurring_provider.dart';
import 'package:kuber/features/settings/providers/settings_provider.dart';
import 'package:kuber/features/transactions/data/transaction.dart';
import 'package:kuber/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/golden_fonts.dart';
import '../../helpers/isar_test_helper.dart';
import '../../helpers/test_factories.dart';

class FakeLoan implements Loan {
  FakeLoan(this.uid, this.name);
  @override
  final String uid;
  @override
  final String name;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeInv implements Investment {
  FakeInv(this.uid, this.name);
  @override
  final String uid;
  @override
  final String name;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeRule implements RecurringRule {
  FakeRule(this.id, this.name);
  @override
  final int id;
  @override
  final String name;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class FakeRules extends RecurringListNotifier {
  @override
  FutureOr<List<RecurringRule>> build() => [FakeRule(7, 'Netflix')];
}

class FakeLoans extends LoanListNotifier {
  @override
  FutureOr<List<Loan>> build() => [FakeLoan('L1', 'Home loan')];
}

class FakeInvs extends InvestmentListNotifier {
  @override
  FutureOr<List<Investment>> build() => [FakeInv('I1', 'Nifty 50 Index Fund')];
}

late Isar linkedIsar;

Future<void> linkedSetUpAll() async {
  await initialiseIsarForTests();
  await loadGoldenFonts();
}

/// Fresh database per test: seed, HDFC account, ledger entries for Rahul
/// (lent, uid R1) and Priya (borrowed, uid P1).
Future<void> linkedSetUp() async {
  SharedPreferences.setMockInitialValues({});
  linkedIsar = await openTestIsar();
  await SeedService().seedInitialData(linkedIsar);
  await linkedIsar.writeTxn(() async {
    await linkedIsar.accounts.put(Account()
      ..name = 'HDFC Bank'
      ..type = 'bank'
      ..initialBalance = 1000);
    await linkedIsar.ledgers.put(makeLedger(uid: 'R1', personName: 'Rahul'));
    await linkedIsar.ledgers
        .put(makeLedger(uid: 'P1', personName: 'Priya', type: 'borrowed'));
  });
}

Future<void> linkedTearDown() => closeAndCleanIsar(linkedIsar);

Future<int> putTxn(Transaction t) =>
    linkedIsar.writeTxn(() => linkedIsar.transactions.put(t));

Transaction loanTxn({String id = 'L1', String name = 'EMI - Home loan'}) =>
    makeTransaction(
        name: name,
        amount: 21696,
        createdAt: DateTime(2026, 11, 5, 9),
        linkedRuleId: id,
        linkedRuleType: 'loan')
      ..sourceType = 'loan'
      ..sourceId = id;

Transaction lentTxn({String id = 'R1'}) => makeTransaction(
    name: 'Lent to Rahul',
    amount: 2500,
    createdAt: DateTime(2026, 11, 5, 9),
    linkedRuleId: id,
    linkedRuleType: 'lent');

Transaction borrowedTxn() => makeTransaction(
    name: 'Borrowed from Priya',
    amount: 8000,
    type: 'income',
    createdAt: DateTime(2026, 11, 5, 9),
    linkedRuleId: 'P1',
    linkedRuleType: 'borrowed');

Transaction invTxn({String id = 'I1'}) => makeTransaction(
    name: 'Contribution - Nifty 50 Index Fund',
    amount: 5500,
    createdAt: DateTime(2026, 11, 5, 9),
    linkedRuleId: id,
    linkedRuleType: 'investment')
  ..sourceType = 'investment'
  ..sourceId = id;

ProviderContainer linkedContainer() {
  final c = ProviderContainer(overrides: [
    isarProvider.overrideWithValue(linkedIsar),
    loanListProvider.overrideWith(FakeLoans.new),
    investmentListProvider.overrideWith(FakeInvs.new),
    recurringListProvider.overrideWith(FakeRules.new),
  ]);
  return c;
}

ThemeData linkedTheme({
  Brightness b = Brightness.light,
  ThemeVariant v = ThemeVariant.signature,
  bool pureBlack = false,
}) =>
    b == Brightness.dark
        ? AppTheme.dark(const Locale('en'), v, pureBlack)
        : AppTheme.light(const Locale('en'), v);

/// Pumps [home] on a 412 x 892 phone with a real-time wait for Isar.
Future<ProviderContainer> pumpLinked(
  WidgetTester t,
  Widget home, {
  ProviderContainer? container,
  ThemeData? theme,
  double scale = 1,
  Size size = const Size(412, 892),
}) async {
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  final c = container ?? linkedContainer();
  addTearDown(c.dispose);
  await t.runAsync(() async {
    await SharedPreferences.getInstance();
    await c.read(settingsProvider.future);
  });
  await t.pumpWidget(UncontrolledProviderScope(
    container: c,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme ?? linkedTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: home,
    ),
  ));
  return c;
}

Future<void> settle(WidgetTester t, {int rounds = 6}) async {
  for (var i = 0; i < rounds; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    await t.pump(const Duration(milliseconds: 150));
  }
}
