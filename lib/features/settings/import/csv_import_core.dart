import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:csv/csv.dart';

// v7.1.0 CSV import, the pure half: reading, validating and describing a
// file. No Isar, no Flutter, so all of it runs in `Isolate.run` (C4). The
// Isar half lives in csv_import_engine.dart.

/// Why a row did not come in (copy.md "failure_reason values").
enum ImportReason {
  dateUnrecognised('date_unrecognised'),
  amountInvalid('amount_invalid'),
  typeInvalid('type_invalid'),
  transferAccountMissing('transfer_account_missing'),

  /// A warning, not a failure: the row is imported with a guessed type.
  accountTypeInvalid('account_type_invalid'),
  layoutUnknown('layout_unknown');

  final String code;
  const ImportReason(this.code);
}

/// The five account types of the file format (handoff Part C).
enum AccountKind {
  bank('bank'),
  cash('cash'),
  wallet('wallet'),
  creditCard('credit_card'),
  overdraft('overdraft');

  final String csv;
  const AccountKind(this.csv);

  static AccountKind? fromCsv(String raw) {
    final v = raw.trim().toLowerCase().replaceAll(RegExp(r'[\s-]+'), '_');
    for (final k in AccountKind.values) {
      if (k.csv == v) return k;
    }
    return null;
  }
}

const kRequiredColumns = ['date', 'amount', 'type'];
const kDefaultCategoryName = 'Other';
const kDefaultAccountName = 'Cash';

/// An account type guessed from the name (older files have no account_type).
class AccountGuess {
  final AccountKind kind;

  /// The word in the name that decided it; null for the plain "bank" fallback.
  final String? word;
  const AccountGuess(this.kind, this.word);
}

AccountGuess guessAccountKind(String name) {
  final n = name.toLowerCase();
  // "card" / "credit" win over a bank name in the same string.
  for (final w in const ['card', 'credit']) {
    if (n.contains(w)) return AccountGuess(AccountKind.creditCard, w);
  }
  for (final w in const ['wallet', 'paytm', 'phonepe', 'gpay', 'amazon pay']) {
    if (n.contains(w)) return AccountGuess(AccountKind.wallet, w);
  }
  if (n.contains('cash')) return const AccountGuess(AccountKind.cash, 'cash');
  if (n.contains('overdraft')) {
    return const AccountGuess(AccountKind.overdraft, 'overdraft');
  }
  if (RegExp(r'(^|[^a-z])od([^a-z]|$)').hasMatch(n)) {
    return const AccountGuess(AccountKind.overdraft, 'OD');
  }
  return const AccountGuess(AccountKind.bank, null);
}

/// One data row of the file, validated.
class ParsedRow {
  /// Spreadsheet row number (the header is row 1).
  final int rowNumber;

  /// The cells exactly as in the file (trimmed), for "Download failed rows".
  final List<String> cells;

  /// Set when the row cannot be imported.
  ImportReason? failure;

  /// Set (with the row still importable) when account_type was not one of the
  /// five values; the guess is used.
  bool accountTypeInvalid = false;

  // Valid rows only from here.
  bool isTransfer = false;

  /// 'expense' or 'income' (a transfer imports as an expense and an income leg).
  String type = 'expense';
  DateTime? date;
  double amount = 0;
  String name = '';
  String category = '';
  String group = '';
  String account = '';
  AccountKind? accountKind;
  String from = '';
  String to = '';
  String notes = '';
  List<String> tags = const [];

  ParsedRow(this.rowNumber, this.cells);
}

/// A distinct account named in the file.
class FileAccount {
  final String key;
  final String name;
  int rows = 0;

  /// From a valid account_type cell; null when the file did not say.
  AccountKind? explicitKind;
  FileAccount(this.key, this.name);
}

class ParsedCsv {
  /// The header cells as in the file.
  final List<String> headers;
  final List<String> normHeaders;
  final List<ParsedRow> rows;
  final int blankLines;

  /// Required columns that are not in the header.
  final List<String> missing;
  final List<FileAccount> accounts;
  final bool hasAccountTypeColumn;

  ParsedCsv({
    required this.headers,
    required this.normHeaders,
    required this.rows,
    required this.blankLines,
    required this.missing,
    required this.accounts,
    required this.hasAccountTypeColumn,
  });

  bool get isEmpty => rows.isEmpty && blankLines == 0;
  bool get hasColumnProblem => missing.isNotEmpty;
  Iterable<ParsedRow> get valid => rows.where((r) => r.failure == null);
  Iterable<ParsedRow> get failed => rows.where((r) => r.failure != null);
}

/// A file that cannot be a CSV (binary, a PDF renamed).
class NotCsvException implements Exception {
  const NotCsvException();
}

String _decode(List<int> bytes) {
  // A NUL byte or a PDF header: not text.
  final head = bytes.length > 1024 ? bytes.sublist(0, 1024) : bytes;
  if (head.contains(0) ||
      (head.length > 4 && String.fromCharCodes(head.take(5)) == '%PDF-')) {
    throw const NotCsvException();
  }
  return utf8.decode(bytes, allowMalformed: true);
}

/// Reads and validates [path] off the UI isolate. Falls back to the calling
/// isolate where isolates are unavailable (web).
Future<ParsedCsv> parseCsvFile(String path) async {
  String read() => _decode(File(path).readAsBytesSync());
  try {
    return await Isolate.run(() => parseCsvForImport(read()));
  } on UnsupportedError {
    return parseCsvForImport(read());
  }
}

/// Same for text already in memory (DataService.importData, tests).
Future<ParsedCsv> parseCsvText(String content) async {
  try {
    return await Isolate.run(() => parseCsvForImport(content));
  } on UnsupportedError {
    return parseCsvForImport(content);
  }
}

String _norm(String h) => h
    .replaceAll('﻿', '')
    .trim()
    .toLowerCase()
    .replaceAll(RegExp(r'[\s-]+'), '_');

/// Pure: decode, validate every row, never drop one without a reason.
ParsedCsv parseCsvForImport(String content) {
  if (content.startsWith('﻿')) content = content.substring(1);
  final table = content.trim().isEmpty
      ? <List<dynamic>>[]
      : Csv(dynamicTyping: false).decode(content);
  if (table.isEmpty) {
    return ParsedCsv(
      headers: const [],
      normHeaders: const [],
      rows: const [],
      blankLines: 0,
      missing: List.of(kRequiredColumns),
      accounts: const [],
      hasAccountTypeColumn: false,
    );
  }
  final headers = [
    for (final c in table.first) c.toString().replaceAll('﻿', '').trim()
  ];
  final norm = [for (final h in headers) _norm(h)];
  final index = <String, int>{};
  for (var i = 0; i < norm.length; i++) {
    index.putIfAbsent(norm[i], () => i);
  }
  final missing = [
    for (final c in kRequiredColumns)
      if (!index.containsKey(c)) c
  ];

  final rows = <ParsedRow>[];
  var blank = 0;
  for (var i = 1; i < table.length; i++) {
    final cells = [for (final c in table[i]) c.toString().trim()];
    if (cells.every((c) => c.isEmpty)) {
      blank++;
      continue;
    }
    final row = ParsedRow(i + 1, cells);
    if (missing.isNotEmpty) {
      row.failure = ImportReason.layoutUnknown;
    } else {
      _validate(row, (h) {
        final ix = index[h];
        return ix == null || ix >= cells.length ? '' : cells[ix];
      });
    }
    rows.add(row);
  }

  final accounts = <String, FileAccount>{};
  void touch(String name, {AccountKind? kind}) {
    if (name.isEmpty) return;
    final a = accounts.putIfAbsent(
        name.toLowerCase(), () => FileAccount(name.toLowerCase(), name));
    a.rows++;
    a.explicitKind ??= kind;
  }

  for (final r in rows) {
    if (r.failure != null) continue;
    if (r.isTransfer) {
      touch(r.from, kind: r.accountKind);
      touch(r.to);
    } else {
      touch(r.account, kind: r.accountKind);
    }
  }

  return ParsedCsv(
    headers: headers,
    normHeaders: norm,
    rows: rows,
    blankLines: blank,
    missing: missing,
    accounts: accounts.values.toList()
      ..sort((a, b) => b.rows.compareTo(a.rows)),
    hasAccountTypeColumn: index.containsKey('account_type'),
  );
}

void _validate(ParsedRow r, String Function(String) cell) {
  final type = cell('type').toLowerCase();
  if (type != 'expense' && type != 'income' && type != 'transfer') {
    r.failure = ImportReason.typeInvalid;
    return;
  }
  final date = parseImportDate(cell('date'));
  if (date == null) {
    r.failure = ImportReason.dateUnrecognised;
    return;
  }
  final amount = parseImportAmount(cell('amount'));
  final from = cell('from_account');
  final to = cell('to_account');
  final transfer = type == 'transfer' || (from.isNotEmpty && to.isNotEmpty);
  if (amount == null || amount < 0 || (amount == 0 && !transfer)) {
    r.failure = ImportReason.amountInvalid;
    return;
  }
  r
    ..date = date
    ..amount = amount
    ..name = cell('name')
    ..notes = cell('notes')
    ..tags = [
      for (final t in cell('tags').split('|'))
        if (t.trim().isNotEmpty) t.trim()
    ];
  final accountCell = cell('account');
  final rawKind = cell('account_type');
  final kind = rawKind.isEmpty ? null : AccountKind.fromCsv(rawKind);
  if (rawKind.isNotEmpty && kind == null) r.accountTypeInvalid = true;

  if (transfer) {
    // The `account` column repeats from_account on transfers.
    final src = from.isNotEmpty ? from : accountCell;
    if (src.isEmpty || to.isEmpty) {
      r.failure = ImportReason.transferAccountMissing;
      return;
    }
    r
      ..isTransfer = true
      ..from = src
      ..to = to
      ..accountKind = kind
      ..type = 'expense';
    return;
  }
  var group = cell('group').replaceAll(RegExp(r'\s+'), ' ');
  if (group.length > 15) group = group.substring(0, 15).trim();
  r
    ..type = type
    ..group = group
    ..category = cell('category').isEmpty ? kDefaultCategoryName : cell('category')
    ..account = accountCell.isEmpty ? kDefaultAccountName : accountCell
    ..accountKind = kind;
}

const _months = {
  'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6,
  'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
};

const _time =
    r'(?:[T ]\s*(\d{1,2}):(\d{2})(?::(\d{2})(?:[.,]\d+)?)?\s*([AaPp][Mm])?)?\s*(Z|[+-]\d{2}:?\d{2})?';
final _isoDate = RegExp('^(\\d{4})[-/.](\\d{1,2})[-/.](\\d{1,2})$_time\$');
final _dmyDate = RegExp('^(\\d{1,2})[-/.](\\d{1,2})[-/.](\\d{4})$_time\$');
final _dMonDate =
    RegExp('^(\\d{1,2})[ -]([A-Za-z]{3,9})\\.?,?[ -](\\d{4})$_time\$');
final _monDDate =
    RegExp('^([A-Za-z]{3,9})\\.? (\\d{1,2}),? (\\d{4})$_time\$');

/// Dates seen in real exports: 2026-11-28, 2026-11-28T09:00:00(.000)(Z),
/// 28/11/2026, 28-11-2026, 28.11.2026, 28 Nov 2026, Nov 28, 2026, each with an
/// optional time (24 h or AM / PM). Day first for the numeric forms (India).
/// Null when nothing fits or the date does not exist (31/02/2026).
DateTime? parseImportDate(String raw) {
  final s = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (s.isEmpty) return null;
  int? y, mo, d;
  RegExpMatch? m;
  if ((m = _isoDate.firstMatch(s)) != null) {
    y = int.parse(m!.group(1)!);
    mo = int.parse(m.group(2)!);
    d = int.parse(m.group(3)!);
  } else if ((m = _dmyDate.firstMatch(s)) != null) {
    d = int.parse(m!.group(1)!);
    mo = int.parse(m.group(2)!);
    y = int.parse(m.group(3)!);
  } else if ((m = _dMonDate.firstMatch(s)) != null) {
    d = int.parse(m!.group(1)!);
    mo = _months[m.group(2)!.substring(0, 3).toLowerCase()];
    y = int.parse(m.group(3)!);
  } else if ((m = _monDDate.firstMatch(s)) != null) {
    mo = _months[m!.group(1)!.substring(0, 3).toLowerCase()];
    d = int.parse(m.group(2)!);
    y = int.parse(m.group(3)!);
  }
  if (m == null || mo == null || mo < 1 || mo > 12 || d! < 1 || d > 31) {
    return null;
  }
  var h = int.tryParse(m.group(4) ?? '') ?? 0;
  final mi = int.tryParse(m.group(5) ?? '') ?? 0;
  final sec = int.tryParse(m.group(6) ?? '') ?? 0;
  final ap = m.group(7)?.toLowerCase();
  if (ap != null) {
    if (h < 1 || h > 12) return null;
    h = h % 12 + (ap == 'pm' ? 12 : 0);
  }
  if (h > 23 || mi > 59 || sec > 59) return null;
  final tz = m.group(8);
  final out = tz == null
      ? DateTime(y!, mo, d, h, mi, sec)
      : DateTime.utc(y!, mo, d, h, mi, sec);
  if (out.month != mo || out.day != d) return null; // 31 Feb rolled over
  if (tz == null || tz == 'Z') return tz == null ? out : out.toLocal();
  final sign = tz.startsWith('-') ? -1 : 1;
  final digits = tz.substring(1).replaceAll(':', '');
  final off = Duration(
      hours: int.parse(digits.substring(0, 2)),
      minutes: int.parse(digits.substring(2)));
  return (sign > 0 ? out.subtract(off) : out.add(off)).toLocal();
}

/// "1,200", "rupee sign 500", "Rs. 1,20,000.50", " 45 " → number. Null when it is not
/// one. Indian and western grouping, currency symbols and spaces are ignored.
// The rupee sign is built from its code point (currency_symbol_guard_test).
final _currencyMarks = RegExp('(?:${String.fromCharCode(0x20B9)}|rs\\.?|inr)', caseSensitive: false);

double? parseImportAmount(String raw) {
  var s = raw
      .replaceAll(_currencyMarks, '')
      .replaceAll(RegExp(r'[,\s ]'), '');
  if (s.startsWith('+')) s = s.substring(1);
  if (s.isEmpty) return null;
  final v = double.tryParse(s);
  return v != null && v.isFinite ? v : null;
}

/// The "Download failed rows" file (C3): the original header and columns in
/// their original order, plus `failure_reason`. If the header already has a
/// failure_reason column (a failed-rows file imported again) its value is
/// replaced, never repeated.
String buildFailedRowsCsv(List<String> headers, Iterable<ParsedRow> failed) {
  final existing = headers.indexWhere((h) => _norm(h) == 'failure_reason');
  final head = existing >= 0 ? List.of(headers) : [...headers, 'failure_reason'];
  final reasonAt = existing >= 0 ? existing : headers.length;
  final out = <List<String>>[head];
  for (final r in failed) {
    final cells = List<String>.generate(
        headers.length, (i) => i < r.cells.length ? r.cells[i] : '');
    if (existing >= 0) {
      cells[reasonAt] = r.failure!.code;
    } else {
      cells.add(r.failure!.code);
    }
    out.add(cells);
  }
  return Csv().encode(out);
}
