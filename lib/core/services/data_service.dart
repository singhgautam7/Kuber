import 'package:isar_community/isar.dart';

import '../../features/accounts/data/account.dart';
import '../../features/categories/data/category.dart';
import '../../features/transactions/data/transaction.dart';
import '../../features/transactions/services/suggestion_service.dart';
import '../../features/settings/import/csv_import_core.dart';
import '../../features/settings/import/csv_import_engine.dart';
import '../../features/categories/data/category_group.dart';
import '../../features/tags/data/tag.dart';
import '../../features/tags/data/transaction_tag.dart';
export '../../features/settings/import/csv_import_engine.dart' show ImportCancelled;
import 'csv_service.dart';
import 'json_backup_service.dart';
import '../database/vnext_migration.dart';
import 'mock_data_service.dart';
import '../../features/pro/trial/trial_store.dart' show clearKeepingEntitlement;


class ImportResult {
  final int successCount;
  final int failureCount;
  final String? error;

  /// CSV only: rows skipped as possible duplicates, and the rows that failed
  /// with their reasons (empty for other imports).
  final int duplicateCount;
  final List<ParsedRow> failures;

  ImportResult({
    required this.successCount,
    required this.failureCount,
    this.error,
    this.duplicateCount = 0,
    this.failures = const [],
  });
}

class DataService {
  final Isar isar;
  final CsvService _csvService = CsvService();

  DataService(this.isar);

  /// Exports all data to a single CSV string.
  Future<Map<String, String>> exportData() async {
    final transactions = await isar.transactions.where().findAll();
    final categories = await isar.categorys.where().findAll();
    final accounts = await isar.accounts.where().findAll();
    final tags = await isar.tags.where().findAll();
    final transactionTags = await isar.transactionTags.where().findAll();
    final groups = await isar.categoryGroups.where().findAll();

    final categoryNames = {for (var c in categories) c.id.toString(): c.name};
    final accountNames = {for (var a in accounts) a.id.toString(): a.name};
    final groupNameMap = {for (var g in groups) g.id: g.name};
    final categoryToGroupName = {
      for (var c in categories)
        if (c.groupId != null) c.id.toString(): groupNameMap[c.groupId] ?? ''
    };
    final tagNameMap = {for (var t in tags) t.id: t.name};

    final Map<int, List<String>> txTagsMap = {};
    for (var bridge in transactionTags) {
      final name = tagNameMap[bridge.tagId];
      if (name != null) {
        txTagsMap.putIfAbsent(bridge.transactionId, () => []).add(name);
      }
    }

    final csvContent = _csvService.exportTransactions(
      transactions: transactions,
      categoryNames: categoryNames,
      accountNames: accountNames,
      groupNames: categoryToGroupName,
      transactionTags: txTagsMap,
      accountKinds: {
        for (var a in accounts) a.id.toString(): accountKindOf(a).csv,
      },
    );

    return {'transactions.csv': csvContent};
  }

  /// The CSV import template. Saved by the UI through `saveUserFile`.
  String templateCsv() => _csvService.generateTemplate();

  /// Imports data from CSV text. If [override] is true, clears all data first.
  ///
  /// All or nothing: one transaction holds the clear and every insert, so a
  /// stop, an error or a crash rolls the wipe back too and the user is never
  /// left with erased or partly imported data. (The import screen uses
  /// [runCsvImport] directly, in batches, after a preview.)
  ///
  /// Rows are validated first (csv_import_core.dart). Every row is imported
  /// or counted as failed with a reason; duplicates are never skipped here.
  ///
  /// [onProgress] gets rows done and total. [cancelled] is checked between
  /// batches; true rolls everything back.
  Future<ImportResult> importData(
    String csvContent, {
    bool override = false,
    void Function(int done, int total)? onProgress,
    bool Function()? cancelled,
  }) async {
    try {
      final parsed = await parseCsvText(csvContent);
      if (parsed.isEmpty) {
        return ImportResult(successCount: 0, failureCount: 0, error: 'Empty file');
      }
      final plan = await buildImportPlan(isar, parsed, clean: override);
      final o = await runCsvImport(
        isar,
        plan,
        atomic: true,
        shouldStop: cancelled,
        onProgress: onProgress == null
            ? null
            : (p) => onProgress(p.done, p.total),
      );
      if (o.rolledBack) {
        return ImportResult(
            successCount: 0, failureCount: 0, error: ImportCancelled.message);
      }
      return ImportResult(
        successCount: o.imported,
        failureCount: o.failed.length,
        error: o.error,
        duplicateCount: o.duplicates,
        failures: o.failed,
      );
    } catch (e) {
      return ImportResult(successCount: 0, failureCount: 0, error: e.toString());
    }
  }

  /// Exports all data as a JSON backup string.
  Future<String> exportJson() async {
    return JsonBackupService().exportJson(isar);
  }

  /// Imports data from a JSON backup string (clears all existing data).
  /// [onProgress] reports live restore progress per collection.
  Future<ImportResult> importJson(
    String jsonContent, {
    ImportProgressCallback? onProgress,
  }) async {
    final result = await JsonBackupService()
        .importJson(isar, jsonContent, onProgress: onProgress);
    // Older backups (version 1) restore through the same vNext migration;
    // version 2 rows are already migrated (dataVersion 1) and are skipped.
    if (result.error == null) await VNextMigration.run(isar);
    // Rebuild suggestions from the restored transactions
    onProgress?.call('suggestions', 0, 0);
    await _rebuildSuggestions();
    return result;
  }

  /// Generates mock data.
  Future<void> generateMockData() async {
    await MockDataService.generate(isar);
    // Demo loans, SIPs and rules are written in the old shape; give them
    // schedules the same way a restore does.
    await VNextMigration.run(isar);
    // Upsert suggestions for all generated transactions
    await _rebuildSuggestions();
  }

  /// Rebuilds the suggestion table from every transaction.
  /// Shared by JSON import and mock-data generation.
  Future<void> _rebuildSuggestions() async {
    await SuggestionService(isar).rebuildAll();
  }

  /// Clears all data.
  Future<void> clearAllData() async {
    await isar.writeTxn(() => clearKeepingEntitlement(isar));
  }


}
