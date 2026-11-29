import 'package:csv/csv.dart';
import '../../features/transactions/data/transaction.dart';

class CsvService {
  static const List<String> headers = [
    'id',
    'date',
    'name',
    'amount',
    'type',
    'category',
    'account',
    'account_type',
    'notes',
    'from_account',
    'to_account',
    'tags',
    'group',
    'frequency',
  ];

  /// Generates a CSV template with only headers.
  String generateTemplate() {
    return Csv().encode([headers]);
  }

  /// Exports a list of transactions to a CSV string.
  ///
  /// [accountKinds] maps account id -> `account_type` value (bank, cash,
  /// wallet, credit_card, overdraft). A transfer is one row built from its
  /// expense leg and its income leg; its tags are the union of both legs'.
  String exportTransactions({
    required List<Transaction> transactions,
    required Map<String, String> categoryNames, // id -> name
    required Map<String, String> accountNames,  // id -> name
    required Map<String, String> groupNames,    // categoryId -> groupName
    required Map<int, List<String>> transactionTags, // txId -> list of tag names
    Map<String, String> accountKinds = const {}, // account id -> account_type
  }) {
    final List<List<dynamic>> rows = [headers];

    // Legs by transferId, in id order. Ids that repeat (an old import glued
    // several transfers under one id) are paired in order, so none is lost.
    final legs = <String, List<Transaction>>{};
    for (final t in transactions) {
      if (t.isTransfer && t.transferId != null) {
        legs.putIfAbsent(t.transferId!, () => []).add(t);
      }
    }
    final seenTransferIds = <String>{};
    for (final tx in transactions) {
      if (tx.isTransfer) {
        if (tx.transferId == null || !seenTransferIds.add(tx.transferId!)) continue;
        final group = legs[tx.transferId]!..sort((a, b) => a.id.compareTo(b.id));
        final froms = group.where((t) => t.type == 'expense').toList();
        final tos = group.where((t) => t.type == 'income').toList();
        final n = froms.length > tos.length ? froms.length : tos.length;
        for (var i = 0; i < n; i++) {
          final from = i < froms.length ? froms[i] : null;
          final to = i < tos.length ? tos[i] : null;
          final main = from ?? to!;
          final tags = {
            ...?(from == null ? null : transactionTags[from.id]),
            ...?(to == null ? null : transactionTags[to.id]),
          };
          final fromAcc = from?.accountId;
          rows.add([
            main.id,
            main.createdAt.toIso8601String(),
            main.name,
            main.amount,
            'transfer',
            '',
            accountNames[fromAcc] ?? '',
            accountKinds[fromAcc] ?? '',
            main.notes ?? '',
            accountNames[fromAcc] ?? '',
            to != null ? accountNames[to.accountId] ?? '' : '',
            tags.join('|'),
            '',
            '',
          ]);
        }
        continue;
      }
      final tags = transactionTags[tx.id] ?? [];
      rows.add([
        tx.id,
        tx.createdAt.toIso8601String(),
        tx.name,
        tx.amount,
        tx.type,
        categoryNames[tx.categoryId] ?? '',
        accountNames[tx.accountId] ?? '',
        accountKinds[tx.accountId] ?? '',
        tx.notes ?? '',
        '',
        '',
        tags.join('|'),
        groupNames[tx.categoryId] ?? '',
        '',
      ]);
    }

    return Csv().encode(rows);
  }

  /// Parses CSV content into a list of maps.
  List<Map<String, String>> parseCsv(String csvContent) {
    final List<List<dynamic>> rows = Csv(dynamicTyping: false).decode(csvContent);
    if (rows.isEmpty) return [];

    final headerRow = rows.first.map((e) => e.toString().toLowerCase().trim()).toList();
    final List<Map<String, String>> data = [];

    for (var i = 1; i < rows.length; i++) {
      final row = rows[i];
      final Map<String, String> entry = {};
      for (var j = 0; j < headerRow.length; j++) {
        if (j < row.length) {
          entry[headerRow[j]] = row[j].toString().trim();
        }
      }
      if (entry.isNotEmpty) data.add(entry);
    }

    return data;
  }
}
