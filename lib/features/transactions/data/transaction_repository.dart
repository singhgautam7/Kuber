import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';

import '../../../core/database/isar_service.dart' show kIsarSchemas;

import '../../../core/database/base_repository.dart';
import '../../investments/data/investment.dart';
import '../../ledger/data/ledger.dart';
import '../../loans/data/loan.dart';
import '../../tags/data/transaction_tag.dart';
import '../helpers/transaction_display.dart';
import 'transaction.dart';

/// Thrown when a change touches a locked field of (or deletes) a transaction
/// whose loan / ledger / investment still exists (v7.1.0 Part D). The owning
/// feature passes `owner: true`.
class LinkedTransactionLockedException implements Exception {
  final int transactionId;
  final String field;
  const LinkedTransactionLockedException(this.transactionId, this.field);
  @override
  String toString() =>
      'LinkedTransactionLockedException(txn $transactionId, $field)';
}

class TransactionRepository extends BaseRepository<Transaction> {
  TransactionRepository(super.isar);

  /// Every transaction, newest first. On the app's database the query and
  /// its deserialisation run on a helper isolate: the whole table is ~20-30
  /// ms of decoding on a 6k ledger, which landed on the UI thread during
  /// Home's first frames (loan accuracy D2, specs/loan-accuracy/performance.md).
  /// Isolate.run hands the list back without copying.
  Future<List<Transaction>> getAll() async {
    final dir = isar.directory;
    if (!kIsWeb && isar.name == Isar.defaultName && dir != null && offloadGetAll) {
      try {
        return await Isolate.run(() async {
          final helper = await Isar.open(kIsarSchemas, directory: dir, inspector: false);
          try {
            return await helper.transactions.where().sortByCreatedAtDesc().findAll();
          } finally {
            await helper.close();
          }
        });
      } catch (e) {
        debugPrint('Kuber: transaction load on a helper isolate failed, loading here: $e');
      }
    }
    return isar.transactions.where().sortByCreatedAtDesc().findAll();
  }

  /// Tests open their own temporary databases in this isolate.
  @visibleForTesting
  static bool offloadGetAll = true;

  Future<Transaction?> getById(Id id) async {
    return isar.transactions.get(id);
  }

  /// The row with [id] on every change; null once it is deleted.
  Stream<Transaction?> watchById(Id id) =>
      isar.transactions.watchObject(id);

  /// True when [t] is linked and its source record still exists (one get by uid).
  Future<bool> isLockedLinked(Transaction t) async {
    final kind = linkedKindOf(t);
    final uid = linkedSourceIdOf(t);
    if (kind == null || uid == null) return false;
    switch (kind) {
      case LinkedKind.loan:
        return await isar.loans.filter().uidEqualTo(uid).count() > 0;
      case LinkedKind.lent:
      case LinkedKind.borrowed:
        return await isar.ledgers.filter().uidEqualTo(uid).count() > 0;
      case LinkedKind.investment:
        return await isar.investments.filter().uidEqualTo(uid).count() > 0;
    }
  }

  /// First locked field that differs from the stored row, or null.
  String? _changedLockedField(Transaction old, Transaction t) {
    if (old.amount != t.amount) return 'amount';
    if (old.createdAt != t.createdAt) return 'date';
    if (old.accountId != t.accountId) return 'account';
    if (old.type != t.type) return 'type';
    if (old.isTransfer != t.isTransfer) return 'isTransfer';
    if (old.linkedRuleId != t.linkedRuleId) return 'linkedRuleId';
    if (old.linkedRuleType != t.linkedRuleType) return 'linkedRuleType';
    if (old.sourceType != t.sourceType) return 'sourceType';
    if (old.sourceId != t.sourceId) return 'sourceId';
    return null;
  }

  Future<int> save(Transaction t, {bool owner = false}) async {
    if (!owner && t.id != Isar.autoIncrement) {
      final old = await isar.transactions.get(t.id);
      if (old != null && await isLockedLinked(old)) {
        final f = _changedLockedField(old, t);
        if (f != null) throw LinkedTransactionLockedException(t.id, f);
      }
    }
    t.nameLower = t.name.toLowerCase();
    t.updatedAt = DateTime.now();
    return isar.writeTxn(() => isar.transactions.put(t));
  }

  /// Persists many transactions in a single write transaction (atomic — either
  /// all land or none do). Used by Quick Add / Ask Kuber confirm so a
  /// multi-line entry never half-commits. Returns the assigned ids in order.
  Future<List<int>> saveAll(List<Transaction> txns) async {
    if (txns.isEmpty) return const [];
    final now = DateTime.now();
    for (final t in txns) {
      t.nameLower = t.name.toLowerCase();
      t.updatedAt = now;
    }
    final ids = <int>[];
    await isar.writeTxn(() async {
      for (final t in txns) {
        ids.add(await isar.transactions.put(t));
      }
    });
    return ids;
  }

  /// Tag links of deleted rows, kept so Undo ([restore]) brings them back.
  final Map<int, List<int>> _removedTags = {};

  /// Inside a writeTxn: deletes the rows and their tag junction rows (no
  /// orphans), remembering the tags for Undo.
  Future<void> _deleteRows(List<Id> ids) async {
    if (_removedTags.length > 500) _removedTags.clear();
    for (final id in ids) {
      final links =
          await isar.transactionTags.where().transactionIdEqualTo(id).findAll();
      if (links.isNotEmpty) {
        _removedTags[id] = [for (final l in links) l.tagId];
        await isar.transactionTags.deleteAll([for (final l in links) l.id]);
      }
    }
    await isar.transactions.deleteAll(ids);
  }

  Future<void> delete(Id id, {bool owner = false}) async {
    if (!owner) {
      final old = await isar.transactions.get(id);
      if (old != null && await isLockedLinked(old)) {
        throw LinkedTransactionLockedException(id, 'delete');
      }
    }
    await isar.writeTxn(() => _deleteRows([id]));
  }

  /// Deletes many transactions in a single write transaction. Linked rows
  /// whose source exists are skipped (unless [owner]); returns the skipped ids.
  Future<List<Id>> deleteByIds(List<Id> ids, {bool owner = false}) async {
    if (ids.isEmpty) return const [];
    final skipped = <Id>[];
    var toDelete = ids;
    if (!owner) {
      toDelete = [];
      final rows = await isar.transactions.getAll(ids);
      for (var i = 0; i < ids.length; i++) {
        final r = rows[i];
        if (r != null && await isLockedLinked(r)) {
          skipped.add(ids[i]);
        } else {
          toDelete.add(ids[i]);
        }
      }
    }
    if (toDelete.isNotEmpty) {
      await isar.writeTxn(() => _deleteRows(toDelete));
    }
    return skipped;
  }

  Future<void> restore(Transaction t) async {
    t.nameLower = t.name.toLowerCase();
    final tags = _removedTags.remove(t.id);
    await isar.writeTxn(() async {
      await isar.transactions.put(t);
      if (tags != null) {
        await isar.transactionTags.putAll([
          for (final tagId in tags)
            TransactionTag()
              ..transactionId = t.id
              ..tagId = tagId,
        ]);
      }
    });
  }

  Future<List<Transaction>> getSuggestions(String query) async {
    if (query.isEmpty) return [];

    final all = await isar.transactions
        .filter()
        .nameContains(query, caseSensitive: false)
        .sortByUpdatedAtDesc()
        .findAll();

    // Deduplicate: keep only most recent per lowercase name
    final seen = <String>{};
    return all.where((t) => seen.add(t.name.toLowerCase())).take(5).toList();
  }



  Future<Transaction?> findTransferPair(String transferId, int excludeId) async {
    final pair = await isar.transactions
        .filter()
        .transferIdEqualTo(transferId)
        .findAll();
    return pair.where((t) => t.id != excludeId).firstOrNull;
  }

  Future<List<int>> saveTransfer({
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required DateTime createdAt,
    String? notes,
    List<int> tagIds = const [],
  }) async {
    if (fromAccountId == toAccountId) {
      throw ArgumentError('FROM and TO accounts must be different');
    }
    if (amount <= 0) {
      throw ArgumentError('Amount must be greater than 0');
    }

    final transferId = newTransferId();

    final fromTxn = Transaction()
      ..name = ''
      ..nameLower = ''
      ..amount = amount
      ..type = 'expense'
      ..accountId = fromAccountId
      ..categoryId = ''
      ..isTransfer = true
      ..transferId = transferId
      ..notes = notes

      ..createdAt = createdAt
      ..updatedAt = DateTime.now();

    final toTxn = Transaction()
      ..name = ''
      ..nameLower = ''
      ..amount = amount
      ..type = 'income'
      ..accountId = toAccountId
      ..categoryId = ''
      ..isTransfer = true
      ..transferId = transferId
      ..notes = notes

      ..createdAt = createdAt
      ..updatedAt = DateTime.now();

    late int fromId, toId;
    await isar.writeTxn(() async {
      fromId = await isar.transactions.put(fromTxn);
      toId = await isar.transactions.put(toTxn);
      await _putTags(fromId, tagIds);
    });
    return [fromId, toId];
  }

  Future<void> _putTags(int txnId, Iterable<int> tagIds) async {
    final ids = tagIds.toSet();
    if (ids.isEmpty) return;
    await isar.transactionTags.putAll([
      for (final tagId in ids)
        TransactionTag()
          ..transactionId = txnId
          ..tagId = tagId,
    ]);
  }

  /// Replaces the pair containing [id] with a new one in one transaction.
  /// [tagIds] null keeps the old expense leg's tags; a list replaces them.
  Future<List<int>> updateTransfer({
    required int id,
    required String fromAccountId,
    required String toAccountId,
    required double amount,
    required DateTime createdAt,
    String? notes,
    List<int>? tagIds,
  }) async {
    final existing = await isar.transactions.get(id);
    if (existing == null) throw ArgumentError('Transaction not found');
    if (fromAccountId == toAccountId) {
      throw ArgumentError('FROM and TO accounts must be different');
    }
    if (amount <= 0) {
      throw ArgumentError('Amount must be greater than 0');
    }

    final pair = existing.transferId != null
        ? await isar.transactions
            .filter()
            .transferIdEqualTo(existing.transferId!)
            .findAll()
        : [existing];
    var keep = tagIds;
    if (keep == null) {
      final expenseLeg = pair.firstWhere((t) => t.type == 'expense',
          orElse: () => existing);
      keep = [
        for (final l in await isar.transactionTags
            .where()
            .transactionIdEqualTo(expenseLeg.id)
            .findAll())
          l.tagId,
      ];
    }

    final transferId = newTransferId();
    Transaction leg(String type, String account) => Transaction()
      ..name = ''
      ..nameLower = ''
      ..amount = amount
      ..type = type
      ..accountId = account
      ..categoryId = ''
      ..isTransfer = true
      ..transferId = transferId
      ..notes = notes
      ..createdAt = createdAt
      ..updatedAt = DateTime.now();

    late int fromId, toId;
    await isar.writeTxn(() async {
      await _deleteRows([for (final t in pair) t.id]);
      _removedTags.removeWhere((k, _) => pair.any((t) => t.id == k));
      fromId = await isar.transactions.put(leg('expense', fromAccountId));
      toId = await isar.transactions.put(leg('income', toAccountId));
      await _putTags(fromId, keep!);
    });
    return [fromId, toId];
  }

  Future<void> deleteTransferPair(String transferId) async {
    final pair = await isar.transactions
        .filter()
        .transferIdEqualTo(transferId)
        .findAll();
    await isar.writeTxn(() => _deleteRows([for (final t in pair) t.id]));
  }
}
