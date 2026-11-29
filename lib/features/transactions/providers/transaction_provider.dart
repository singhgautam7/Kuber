import 'dart:async';

import 'package:flutter/material.dart' show DateUtils;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../tutorial/providers/tutorial_sandbox_provider.dart';
import '../../../core/services/attachment_service.dart';
import '../data/transaction.dart';
import '../data/transaction_repository.dart';
import '../helpers/transaction_filters.dart';
import '../../budgets/services/budget_service.dart';
import '../../budgets/providers/budget_provider.dart';
import '../../categories/providers/category_provider.dart';
import '../services/suggestion_service.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository(ref.watch(tutorialAwareIsarProvider));
});

final transactionListProvider =
    AsyncNotifierProvider<TransactionListNotifier, List<Transaction>>(
      TransactionListNotifier.new,
    );

/// Cached transfer-pair account-id map for the whole transaction list.
/// Both the History screen and the Home recent-transactions card render
/// transfer rows and need the paired leg's accountId (O(1) row lookup).
/// Computing this once per transaction-list change — instead of once per
/// widget rebuild — avoids re-scanning every transaction on unrelated
/// rebuilds (e.g. entering selection mode, switching tabs).
final transferPairAccountIdsProvider =
    FutureProvider<Map<int, String>>((ref) async {
  final txns = await ref.watch(transactionListProvider.future);
  return buildTransferPairAccountIds(txns);
});

class TransactionListNotifier extends AsyncNotifier<List<Transaction>> {
  @override
  FutureOr<List<Transaction>> build() {
    return ref.watch(transactionRepositoryProvider).getAll();
  }

  void _invalidateDependencies() {
    ref.invalidate(categoryListProvider);
    ref.invalidate(budgetListProvider);
  }

  Future<int> add(Transaction t) async {
    final id = await ref.read(transactionRepositoryProvider).save(t);
    ref.invalidateSelf();
    _invalidateDependencies();
    if (t.type == 'expense') {
      ref
          .read(budgetServiceProvider)
          .checkAlerts(t.categoryId)
          .catchError((_) {});
    }
    return id;
  }

  /// Persists many transactions atomically (single write txn) and refreshes the
  /// same dependencies a single [add] would — but only once for the whole batch,
  /// so a Quick Add / Ask Kuber confirm of N lines triggers one invalidation
  /// storm, not N. Returns the assigned ids in order.
  Future<List<int>> addMany(List<Transaction> txns) async {
    if (txns.isEmpty) return const [];
    final ids = await ref.read(transactionRepositoryProvider).saveAll(txns);
    ref.invalidateSelf();
    _invalidateDependencies();
    // Suggestion upserts — parity with the other save paths (add-txn, SMS,
    // recurring). Fire-and-forget so confirm stays snappy.
    final suggestions = ref.read(suggestionServiceProvider);
    for (final t in txns) {
      suggestions.upsertSuggestion(t).ignore();
    }
    // Budget alerts once per distinct expense category.
    final expenseCategories = <String>{
      for (final t in txns)
        if (t.type == 'expense') t.categoryId,
    };
    for (final categoryId in expenseCategories) {
      ref.read(budgetServiceProvider).checkAlerts(categoryId).catchError((_) {});
    }
    return ids;
  }

  /// Creates a balance-adjustment transaction for a changed account balance or
  /// credit-card limit spent. Moved verbatim from the old EditBalanceSheet so
  /// the behavior (name, sign, type) is identical — do not change it.
  ///
  /// [diff] is signed: positive raises the balance (income), negative lowers it
  /// (expense). [isCredit] selects the adjustment name used for credit cards.
  Future<void> addBalanceAdjustment({
    required int accountId,
    required double diff,
    required bool isCredit,
  }) async {
    final isPositive = diff > 0;
    final adjustment = Transaction()
      ..name = isCredit ? 'Limit Spent Adjustment' : 'Balance Adjustment'
      ..amount = diff.abs()
      ..type = isPositive ? 'income' : 'expense'
      ..accountId = accountId.toString()
      ..categoryId = ''
      ..isBalanceAdjustment = true
      ..createdAt = DateTime.now()
      ..updatedAt = DateTime.now()
      ..nameLower =
          isCredit ? 'limit spent adjustment' : 'balance adjustment';
    await add(adjustment);
  }

  /// [owner]: the owning feature (loan / ledger / investment) changing its
  /// own linked row. Everyone else gets LinkedTransactionLockedException on a
  /// locked-field change.
  Future<int> updateTransaction(Transaction t, {bool owner = false}) async {
    final repo = ref.read(transactionRepositoryProvider);
    final id = owner ? await repo.save(t, owner: true) : await repo.save(t);
    ref.invalidateSelf();
    _invalidateDependencies();
    if (t.type == 'expense') {
      ref
          .read(budgetServiceProvider)
          .checkAlerts(t.categoryId)
          .catchError((_) {});
    }
    return id;
  }

  Future<void> delete(int id, {bool owner = false}) async {
    final repo = ref.read(transactionRepositoryProvider);
    final attachments = ref.read(attachmentServiceProvider);
    final t = await repo.getById(id);
    if (t != null && t.isTransfer && t.transferId != null) {
      // Delete attachments for both legs of the transfer
      await attachments.deleteAllForTransaction(t.id);
      final pair = await repo.findTransferPair(t.transferId!, t.id);
      if (pair != null) await attachments.deleteAllForTransaction(pair.id);
      await repo.deleteTransferPair(t.transferId!);
    } else {
      // Guard first: a refused delete must not lose the attachments.
      if (t != null && !owner && await repo.isLockedLinked(t)) {
        throw LinkedTransactionLockedException(id, 'delete');
      }
      if (t != null) await attachments.deleteAllForTransaction(t.id);
      owner ? await repo.delete(id, owner: true) : await repo.delete(id);
    }
    ref.invalidateSelf();
    _invalidateDependencies();
    if (t != null && t.type == 'expense' && !t.isTransfer) {
      ref
          .read(budgetServiceProvider)
          .checkAlerts(t.categoryId)
          .catchError((_) {});
    }
  }

  /// Deletes many transactions at once. Expands transfer pairs, clears
  /// attachments, deletes everything in a single transaction, and invalidates
  /// dependent providers exactly once — instead of N reloads for N rows.
  /// Linked rows whose source exists are skipped and counted.
  Future<({int deleted, int skippedLinked})> deleteMany(Iterable<int> ids,
      {bool owner = false}) async {
    final repo = ref.read(transactionRepositoryProvider);
    final attachments = ref.read(attachmentServiceProvider);

    final toDelete = <int>{};
    final affectedExpenseCategories = <String>{};

    for (final id in ids) {
      final t = await repo.getById(id);
      if (t == null) continue;
      toDelete.add(t.id);
      if (t.type == 'expense' && !t.isTransfer) {
        affectedExpenseCategories.add(t.categoryId);
      }
      if (t.isTransfer && t.transferId != null) {
        final pair = await repo.findTransferPair(t.transferId!, t.id);
        if (pair != null) toDelete.add(pair.id);
      }
    }

    if (toDelete.isEmpty) return (deleted: 0, skippedLinked: 0);

    final list = toDelete.toList();
    final skipped = owner
        ? await repo.deleteByIds(list, owner: true)
        : await repo.deleteByIds(list);
    final skippedSet = skipped.toSet();
    for (final id in list) {
      if (!skippedSet.contains(id)) await attachments.deleteAllForTransaction(id);
    }

    ref.invalidateSelf();
    _invalidateDependencies();

    final budgetService = ref.read(budgetServiceProvider);
    for (final cat in affectedExpenseCategories) {
      budgetService.checkAlerts(cat).catchError((_) {});
    }
    return (deleted: list.length - skipped.length, skippedLinked: skipped.length);
  }

  Future<void> restore(Transaction t) async {
    await ref.read(transactionRepositoryProvider).restore(t);
    ref.invalidateSelf();
    _invalidateDependencies();
    if (t.type == 'expense') {
      ref
          .read(budgetServiceProvider)
          .checkAlerts(t.categoryId)
          .catchError((_) {});
    }
  }

  Future<List<int>> saveTransfer({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required DateTime createdAt,
    String? notes,
    List<int> tagIds = const [],
  }) async {
    final ids = await ref
        .read(transactionRepositoryProvider)
        .saveTransfer(
          tagIds: tagIds,
          fromAccountId: fromAccountId,
          toAccountId: toAccountId,
          amount: amount,
          createdAt: createdAt,
          notes: notes,
        );
    ref.invalidateSelf();
    _invalidateDependencies();
    return ids;
  }

  Future<List<int>> updateTransfer({
    required int id,
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required DateTime createdAt,
    String? notes,
    List<int>? tagIds,
  }) async {
    final ids = await ref
        .read(transactionRepositoryProvider)
        .updateTransfer(
          tagIds: tagIds,
          id: id,
          fromAccountId: fromAccountId,
          toAccountId: toAccountId,
          amount: amount,
          createdAt: createdAt,
          notes: notes,
        );
    ref.invalidateSelf();
    _invalidateDependencies();
    return ids;
  }
}

/// Pre-computed spending stats for the dashboard card.
final spendingStatsProvider =
    Provider<
      ({double avgDaily, double monthTotal, double projected, int daysElapsed})
    >((ref) {
      final txns = ref.watch(transactionListProvider).valueOrNull;
      if (txns == null || txns.isEmpty) {
        return (avgDaily: 0, monthTotal: 0, projected: 0, daysElapsed: 0);
      }

      final now = DateTime.now();
      final cutoff90 = now.subtract(const Duration(days: 90));
      final monthStart = DateTime(now.year, now.month, 1);
      final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);

      final expenses = txns.where(
        (t) => t.type == 'expense' && !t.isTransfer && !t.isBalanceAdjustment,
      );

      final monthTotal = expenses
          .where((t) => !t.createdAt.isBefore(monthStart))
          .fold<double>(0.0, (s, t) => s + t.amount);

      final last90 = expenses
          .where((t) => !t.createdAt.isBefore(cutoff90))
          .toList();
      final last90Total = last90.fold<double>(0.0, (s, t) => s + t.amount);

      double avgDaily = 0;
      if (last90.isNotEmpty) {
        final firstDate = last90
            .map((e) => e.createdAt)
            .reduce((min, e) => e.isBefore(min) ? e : min);
        final diff = now.difference(firstDate).inDays + 1;
        final daysActive = diff.clamp(1, 90);
        avgDaily = last90Total / daysActive;
      }

      return (
        avgDaily: avgDaily,
        monthTotal: monthTotal,
        projected: avgDaily * daysInMonth,
        daysElapsed: now.day,
      );
    });
