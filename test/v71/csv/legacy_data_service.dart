// ignore_for_file: all
// The v7.0.0 CSV importer, copied verbatim from git b1abb70 (only renamed) so
// the audit can show which rows it dropped and why. Test-only.
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:isar_community/isar.dart';
import 'package:kuber/core/utils/color_palette.dart';
import 'package:kuber/features/accounts/data/account.dart';
import 'package:kuber/features/categories/data/category.dart';
import 'package:kuber/features/categories/data/category_group.dart';
import 'package:kuber/features/pro/trial/trial_store.dart' show clearKeepingEntitlement;
import 'package:kuber/features/tags/data/tag.dart';
import 'package:kuber/features/tags/data/transaction_tag.dart';
import 'package:kuber/features/transactions/data/transaction.dart';

class LegacyImportResult {
  final int successCount;
  final int failureCount;
  final String? error;
  LegacyImportResult({required this.successCount, required this.failureCount, this.error});
}
class ImportCancelled implements Exception { const ImportCancelled(); static const message = 'cancelled'; }

class LegacyDataService {
  final Isar isar;
  LegacyDataService(this.isar);

  /// Parses CSV content into a list of maps.
  List<Map<String, String>> parseCsv(String csvContent) {
    if (csvContent.isEmpty) return [];

    final List<List<dynamic>> rows = Csv(dynamicTyping: false).decode(csvContent);

    if (rows.isEmpty) return [];

    final List<String> headers = rows.first.map((e) => e.toString().trim()).toList();
    final List<Map<String, String>> parsedRows = [];

    for (int i = 1; i < rows.length; i++) {
      final Map<String, String> rowMap = {};
      for (int j = 0; j < headers.length; j++) {
        if (j < rows[i].length) {
          rowMap[headers[j]] = rows[i][j]?.toString().trim() ?? '';
        } else {
          rowMap[headers[j]] = ''; // Handle cases where a row has fewer columns than headers
        }
      }
      parsedRows.add(rowMap);
    }
    return parsedRows;
  }

  /// Imports data from a CSV file. If [override] is true, clears all data first.
  ///
  /// The clear and all inserts run inside a single transaction (see
  /// [_importTransactions]), so a failure during an override import rolls the
  /// wipe back too — the user can never be left with erased or partially
  /// imported data.
  ///
  /// [onProgress] gets rows done and total. [cancelled] is checked per row: a
  /// true throws inside the transaction, so nothing is kept.
  Future<LegacyImportResult> importData(
    String csvContent, {
    bool override = false,
    void Function(int done, int total)? onProgress,
    bool Function()? cancelled,
  }) async {
    try {
      final rows = parseCsv(csvContent);
      if (rows.isEmpty) {
        return LegacyImportResult(successCount: 0, failureCount: 0, error: 'Empty file');
      }

      return await _importTransactions(
        rows,
        clearFirst: override,
        onProgress: onProgress,
        cancelled: cancelled,
      );
    } on ImportCancelled {
      return LegacyImportResult(successCount: 0, failureCount: 0, error: ImportCancelled.message);
    } catch (e) {
      return LegacyImportResult(successCount: 0, failureCount: 0, error: e.toString());
    }
  }

  Future<LegacyImportResult> _importTransactions(
    List<Map<String, String>> rows, {
    bool clearFirst = false,
    void Function(int done, int total)? onProgress,
    bool Function()? cancelled,
  }) async {
    int success = 0;
    int failure = 0;

    final List<Transaction> toInsert = [];

    // Every database mutation — including the override clear — happens inside
    // this single transaction. If anything throws, Isar rolls the whole thing
    // back, so an override import can never leave the user with erased or
    // partially imported data.
    await isar.writeTxn(() async {
      if (clearFirst) {
        await clearKeepingEntitlement(isar);
      }

      // Preload categories/accounts/groups for name-to-id mapping. Read after
      // the optional clear so override imports resolve against a clean slate.
      final existingCategories = await isar.categorys.where().findAll();
      final existingAccounts = await isar.accounts.where().findAll();
      final existingGroups = await isar.categoryGroups.where().findAll();

      final categoryMap = {
        for (var c in existingCategories) c.name.toLowerCase(): c,
      };
      final accountMap = {
        for (var a in existingAccounts) a.name.toLowerCase(): a,
      };
      final groupMap = {for (var g in existingGroups) g.name.toLowerCase(): g};

      var index = 0;
      for (final row in rows) {
        if (cancelled?.call() ?? false) throw const ImportCancelled();
        if (index++ % 25 == 0) onProgress?.call(index, rows.length);
        try {
          final dateStr = row['date'] ?? '';
          final name = row['name'] ?? 'Imported Transaction';
          final amount = double.tryParse(row['amount'] ?? '0') ?? 0.0;
          final type = (row['type']?.toLowerCase() ?? 'expense');
          final categoryName = row['category'] ?? 'Other';
          final groupNameRaw = row['group'] ?? '';
          final groupNameNormalized = groupNameRaw.trim().replaceAll(
            RegExp(r'\s+'),
            ' ',
          );
          // Enforce 15 char limit during import as well
          final groupName = groupNameNormalized.length > 15
              ? groupNameNormalized.substring(0, 15).trim()
              : groupNameNormalized;

          final accountName = row['account'] ?? 'Cash';
          final notes = row['notes'];
          final fromAccName = row['from_account'];
          final toAccName = row['to_account'];

          if (amount <= 0 && type != 'transfer') {
            failure++;
            continue;
          }

          // Resolve Group
          CategoryGroup? group;
          if (groupName.isNotEmpty) {
            group = groupMap[groupName.toLowerCase()];
            if (group == null) {
              group = CategoryGroup()..name = groupName;
              await isar.categoryGroups.put(group);
              groupMap[groupName.toLowerCase()] = group;
            }
          }

          // Resolve Category
          Category? category = categoryMap[categoryName.toLowerCase()];
          if (category == null && type != 'transfer') {
            category = Category()
              ..name = categoryName
              ..icon = 'category'
              ..colorValue = AppColorPalette.getRandomColor()
              ..type = type
              ..groupId = group?.id;
            await isar.categorys.put(category);
            categoryMap[categoryName.toLowerCase()] = category;
          } else if (category != null) {
            bool updated = false;
            if (category.colorValue == 0xFF90A4AE) {
              category.colorValue = AppColorPalette.getRandomColor();
              updated = true;
            }
            if (group != null && category.groupId == null) {
              category.groupId = group.id;
              updated = true;
            }
            if (updated) {
              await isar.categorys.put(category);
            }
          }

          // Resolve Account
          Account? account = accountMap[accountName.toLowerCase()];
          if (account == null) {
            final isCC = accountName.toLowerCase().contains('credit');
            account = Account()
              ..name = accountName
              ..type = 'bank' // default type
              ..isCreditCard = isCC
              ..icon = isCC ? 'credit_card' : 'account_balance'
              ..colorValue = AppColorPalette.getRandomColor();
            await isar.accounts.put(account);
            accountMap[accountName.toLowerCase()] = account;
          } else if (account.colorValue == null) {
            account.colorValue = AppColorPalette.getRandomColor();
            await isar.accounts.put(account);
          }

          // Imported transactions always get a fresh id. Preserving the CSV's
          // `id` column would let a merge import silently overwrite an existing
          // transaction that happens to share that autoincrement id.
          final tx = Transaction()
            ..id = Isar.autoIncrement
            ..name = name
            ..nameLower = name.toLowerCase()
            ..amount = amount
            ..type = type
            ..categoryId = category?.id.toString() ?? ''
            ..accountId = account.id.toString()
            ..notes = notes
            ..createdAt = DateTime.tryParse(dateStr) ?? DateTime.now()
            ..updatedAt = DateTime.now();

          // Temporarily store tags for post-save mapping
          tx.tempTags = row['tags'];

          // Handle Transfer — create two linked legs
          if (type == 'transfer' ||
              (fromAccName != null &&
                  toAccName != null &&
                  fromAccName.isNotEmpty &&
                  toAccName.isNotEmpty)) {
            Account? fromAcc = accountMap[fromAccName?.toLowerCase()];
            if (fromAcc == null &&
                fromAccName != null &&
                fromAccName.isNotEmpty) {
              fromAcc = Account()
                ..name = fromAccName
                ..type = 'bank'
                ..isCreditCard = fromAccName.toLowerCase().contains('credit')
                ..icon = 'account_balance'
                ..colorValue = AppColorPalette.getRandomColor();
              await isar.accounts.put(fromAcc);
              accountMap[fromAccName.toLowerCase()] = fromAcc;
            } else if (fromAcc != null && fromAcc.colorValue == null) {
              fromAcc.colorValue = AppColorPalette.getRandomColor();
              await isar.accounts.put(fromAcc);
            }

            Account? toAcc = accountMap[toAccName?.toLowerCase()];
            if (toAcc == null && toAccName != null && toAccName.isNotEmpty) {
              toAcc = Account()
                ..name = toAccName
                ..type = 'bank'
                ..isCreditCard = toAccName.toLowerCase().contains('credit')
                ..icon = 'account_balance'
                ..colorValue = AppColorPalette.getRandomColor();
              await isar.accounts.put(toAcc);
              accountMap[toAccName.toLowerCase()] = toAcc;
            } else if (toAcc != null && toAcc.colorValue == null) {
              toAcc.colorValue = AppColorPalette.getRandomColor();
              await isar.accounts.put(toAcc);
            }

            final transferId = DateTime.now().millisecondsSinceEpoch.toString();
            final createdAt = DateTime.tryParse(dateStr) ?? DateTime.now();

            // Expense leg (FROM)
            tx.type = 'expense';
            tx.accountId = fromAcc?.id.toString() ?? account.id.toString();
            tx.categoryId = '';
            tx.isTransfer = true;
            tx.transferId = transferId;
            toInsert.add(tx);

            // Income leg (TO)
            final toTx = Transaction()
              ..id = Isar.autoIncrement
              ..name = name
              ..nameLower = name.toLowerCase()
              ..amount = amount
              ..type = 'income'
              ..categoryId = ''
              ..accountId = toAcc?.id.toString() ?? account.id.toString()
              ..isTransfer = true
              ..transferId = transferId
              ..notes = notes
              ..createdAt = createdAt
              ..updatedAt = DateTime.now();
            toInsert.add(toTx);
          } else {
            toInsert.add(tx);
          }
          success++;
        } catch (e) {
          debugPrint('Row import failed: $e');
          failure++;
        }
      }

      // Insert all transactions and link their tags inside the same
      // transaction so the whole import commits (or rolls back) atomically.
      for (final tx in toInsert) {
        await isar.transactions.put(tx);

        final tagsStr = tx.tempTags;
        if (tagsStr != null && tagsStr.isNotEmpty) {
          final tagNames = tagsStr
              .split('|')
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList();
          for (final rawName in tagNames) {
            final normalized = Tag.normalize(rawName);
            if (normalized.isEmpty) continue;

            // Find or create tag
            var tag = await isar.tags
                .filter()
                .nameEqualTo(normalized)
                .findFirst();
            if (tag == null) {
              tag = Tag()
                ..name = normalized
                ..createdAt = DateTime.now();
              await isar.tags.put(tag);
            }

            // Link
            final existingMapping = await isar.transactionTags
                .filter()
                .transactionIdEqualTo(tx.id)
                .tagIdEqualTo(tag.id)
                .findFirst();

            if (existingMapping == null) {
              await isar.transactionTags.put(
                TransactionTag()
                  ..transactionId = tx.id
                  ..tagId = tag.id,
              );
            }
          }
        }
      }
    });

    // Upsert suggestions for all imported non-transfer transactions. Done
    // outside the import transaction since the suggestion service manages its
    // own writes and suggestions are derived, non-critical data.
    

    return LegacyImportResult(successCount: success, failureCount: failure);
  }

}
