import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:uuid/uuid.dart';

import '../../tools/bill_splitter/providers/people_provider.dart';
import '../../tutorial/providers/tutorial_sandbox_provider.dart';
import '../../transactions/data/transaction.dart';
import '../../transactions/providers/transaction_provider.dart';
import '../data/ledger.dart';
import '../data/ledger_repository.dart';
import '../utils/ledger_calculations.dart' as calc;

final ledgerRepositoryProvider = Provider<LedgerRepository>((ref) {
  return LedgerRepository(ref.watch(tutorialAwareIsarProvider));
});

final ledgerListProvider =
    AsyncNotifierProvider<LedgerListNotifier, List<Ledger>>(
      LedgerListNotifier.new,
    );

class LedgerListNotifier extends AsyncNotifier<List<Ledger>> {
  @override
  FutureOr<List<Ledger>> build() {
    return ref.watch(ledgerRepositoryProvider).getAll();
  }

  Future<int> addLedger({
    required String personName,
    required String type,
    required double amount,
    required String accountId,
    required String categoryId,
    String? notes,
    DateTime? expectedDate,
    DateTime? createdAt,
  }) async {
    final uid = const Uuid().v4();
    final now = createdAt ?? DateTime.now();

    final ledger = Ledger()
      ..uid = uid
      ..personName = personName.trim()
      ..personNameLower = personName.trim().toLowerCase()
      ..type = type
      ..originalAmount = amount
      ..accountId = accountId
      ..categoryId = categoryId
      ..notes = notes
      ..expectedDate = expectedDate
      ..createdAt = now
      ..updatedAt = DateTime.now();

    final id = await ref.read(ledgerRepositoryProvider).save(ledger);

    // Create the initial transaction
    final txnName = type == 'lent'
        ? 'Lent to ${personName.trim()}'
        : 'Borrowed from ${personName.trim()}';
    final txnType = type == 'lent' ? 'expense' : 'income';

    final txn = Transaction()
      ..name = txnName
      ..nameLower = txnName.toLowerCase()
      ..amount = amount
      ..type = txnType
      ..accountId = accountId
      ..categoryId = categoryId
      ..linkedRuleId = uid
      ..linkedRuleType = type
      ..createdAt = now
      ..updatedAt = DateTime.now();

    await ref.read(transactionListProvider.notifier).add(txn);
    ref.invalidateSelf();
    return id;
  }

  Future<void> updateLedger({
    required Ledger ledger,
    required String personName,
    required double amount,
    required String accountId,
    required String categoryId,
    String? notes,
    DateTime? expectedDate,
  }) async {
    ledger
      ..personName = personName.trim()
      ..personNameLower = personName.trim().toLowerCase()
      ..originalAmount = amount
      ..accountId = accountId
      ..categoryId = categoryId
      ..notes = notes
      ..expectedDate = expectedDate
      ..updatedAt = DateTime.now();

    await ref.read(ledgerRepositoryProvider).save(ledger);

    // Update the initial transaction
    final allTxns = await ref.read(transactionListProvider.future);
    // Only the opening "Lent to" / "Borrowed from" row. If it was deleted
    // there is nothing to update: never rewrite a payment row instead (it
    // used to fall back to any linked row, or throw when there was none).
    final initialTxn = allTxns.firstWhereOrNull(
      (t) =>
          t.linkedRuleId == ledger.uid &&
          (t.name.toLowerCase().startsWith('lent to') ||
              t.name.toLowerCase().startsWith('borrowed from')),
    );
    if (initialTxn == null) {
      ref.invalidateSelf();
      return;
    }

    final txnName = ledger.type == 'lent'
        ? 'Lent to ${personName.trim()}'
        : 'Borrowed from ${personName.trim()}';

    initialTxn
      ..name = txnName
      ..nameLower = txnName.toLowerCase()
      ..amount = amount
      ..accountId = accountId
      ..categoryId = categoryId
      ..updatedAt = DateTime.now();

    await ref
        .read(transactionListProvider.notifier)
        .updateTransaction(initialTxn, owner: true);
    ref.invalidateSelf();
  }

  Future<void> deleteLedger(Ledger ledger) async {
    final isar = ref.read(tutorialAwareIsarProvider);

    // Delete all linked transactions
    final linkedTxns = await isar.transactions
        .filter()
        .linkedRuleIdEqualTo(ledger.uid)
        .findAll();

    await isar.writeTxn(() async {
      await isar.transactions.deleteAll(linkedTxns.map((t) => t.id).toList());
      await isar.ledgers.delete(ledger.id);
    });

    ref.invalidate(transactionListProvider);
    ref.invalidateSelf();
  }

  Future<void> addPayment({
    required Ledger ledger,
    required double amount,
    required String accountId,
    DateTime? date,
  }) async {
    final txnName = 'Payment - ${ledger.personName}';
    // Lent: money coming back = income. Borrowed: money going out = expense.
    final txnType = ledger.type == 'lent' ? 'income' : 'expense';

    final txn = Transaction()
      ..name = txnName
      ..nameLower = txnName.toLowerCase()
      ..amount = amount
      ..type = txnType
      ..accountId = accountId
      ..categoryId = ledger.categoryId
      ..linkedRuleId = ledger.uid
      ..linkedRuleType = ledger.type
      ..createdAt = date ?? DateTime.now()
      ..updatedAt = DateTime.now();

    await ref.read(transactionListProvider.notifier).add(txn);
    ref.invalidateSelf();
  }

  Future<void> markSettled({
    required Ledger ledger,
    required String accountId,
  }) async {
    final allTxns = await ref.read(transactionListProvider.future);
    final remaining = calc.computeRemaining(ledger, allTxns);

    if (remaining > 0) {
      await addPayment(ledger: ledger, amount: remaining, accountId: accountId);
    }

    ledger
      ..isSettled = true
      ..updatedAt = DateTime.now();
    await ref.read(ledgerRepositoryProvider).save(ledger);
    ref.invalidateSelf();
  }
}

/// All transactions linked to a specific ledger, sorted newest-first.
final ledgerTransactionsProvider =
    FutureProvider.family<List<Transaction>, String>((ref, ledgerUid) async {
      final all = await ref.watch(transactionListProvider.future);
      return all.where((t) => t.linkedRuleId == ledgerUid).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    });

/// Payment transactions only (excluding initial) for a ledger.
final ledgerPaymentsProvider = FutureProvider.family<List<Transaction>, String>(
  (ref, ledgerUid) async {
    final all = await ref.watch(transactionListProvider.future);
    return all.where((t) {
      if (t.linkedRuleId != ledgerUid) return false;
      final lower = t.name.toLowerCase();
      return !lower.startsWith('lent to') && !lower.startsWith('borrowed from');
    }).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  },
);

/// Distinct person names for autocomplete.
final ledgerPersonNamesProvider = FutureProvider<List<String>>((ref) async {
  ref.watch(ledgerListProvider);
  return ref.read(ledgerRepositoryProvider).getDistinctPersonNames();
});

/// Summary: total to receive and total owed.
final ledgerSummaryProvider = FutureProvider<({double toReceive, double owed})>(
  (ref) async {
    final ledgers = await ref.watch(ledgerListProvider.future);
    final txns = await ref.watch(transactionListProvider.future);
    return (
      toReceive: calc.totalToReceive(ledgers, txns),
      owed: calc.totalOwed(ledgers, txns),
    );
  },
);

class LedgerPersonSuggestion {
  final String personName;
  final bool isSettled;
  final double? remainingAmount;

  const LedgerPersonSuggestion({
    required this.personName,
    required this.isSettled,
    this.remainingAmount,
  });
}

/// Person suggestions for autocomplete in Add/Edit Ledger.
/// Returns suggestions for all saved people (both settled & unsettled).
/// Returns [] when query is empty.
final ledgerPersonSuggestionsProvider =
    Provider.family<List<LedgerPersonSuggestion>, String>((ref, query) {
      final trimmed = query.trim().toLowerCase();
      if (trimmed.isEmpty) return const [];

      final people = ref.watch(peopleListProvider).valueOrNull ?? const [];
      final ledgers = ref.watch(ledgerListProvider).valueOrNull ?? const [];
      final txns = ref.watch(transactionListProvider).valueOrNull ?? const [];

      // Collect all unique person names from People table and Ledger entries
      final nameMap = <String, String>{};
      for (final p in people) {
        final pName = p.name.trim();
        if (pName.isNotEmpty) {
          nameMap[pName.toLowerCase()] = pName;
        }
      }
      for (final l in ledgers) {
        final lName = l.personName.trim();
        if (lName.isNotEmpty) {
          nameMap[l.personNameLower] = lName;
        }
      }

      // Filter matching names
      final matches =
          nameMap.entries.where((e) => e.key.contains(trimmed)).toList();
      if (matches.isEmpty) return const [];

      // Sort matches: prefix matches first, then alphabetical
      matches.sort((a, b) {
        final aPrefix = a.key.startsWith(trimmed);
        final bPrefix = b.key.startsWith(trimmed);
        if (aPrefix != bPrefix) return aPrefix ? -1 : 1;
        return a.value.compareTo(b.value);
      });

      // Pre-group ledgers by personNameLower
      final ledgersByPerson = <String, List<Ledger>>{};
      for (final l in ledgers) {
        ledgersByPerson.putIfAbsent(l.personNameLower, () => []).add(l);
      }

      final results = <LedgerPersonSuggestion>[];
      for (final entry in matches) {
        final nameLower = entry.key;
        final displayName = entry.value;
        final personLedgers = ledgersByPerson[nameLower] ?? const [];

        final openLedgers = personLedgers.where((l) => !l.isSettled).toList();
        if (openLedgers.isNotEmpty) {
          double totalRemaining = 0.0;
          for (final l in openLedgers) {
            totalRemaining += calc.computeRemaining(l, txns);
          }
          results.add(
            LedgerPersonSuggestion(
              personName: displayName,
              isSettled: false,
              remainingAmount: totalRemaining > 0 ? totalRemaining : null,
            ),
          );
        } else {
          results.add(
            LedgerPersonSuggestion(
              personName: displayName,
              isSettled: true,
              remainingAmount: null,
            ),
          );
        }
      }

      return results;
    });

