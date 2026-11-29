import 'dart:io';
import 'dart:math';

import 'package:csv/csv.dart';
import 'package:kuber/features/settings/import/csv_import_core.dart';

/// The user's real 6,500 row file was not shared, so this builds a stand-in in
/// Kuber's export format with every awkward thing an import meets.
class SyntheticCsv {
  final String text;

  /// Spreadsheet row number -> reason the importer must give for that row.
  final Map<int, ImportReason> expectedFailures;
  final int rows;
  final int transfers;

  /// Rows that are exact copies of an earlier row (same date, amount,
  /// account, name). They are NOT duplicates of saved data and must import.
  final int copies;
  const SyntheticCsv(this.text, this.expectedFailures, this.rows,
      this.transfers, this.copies);
}

const syntheticAccounts = [
  'HDFC Savings',
  'Cash',
  'SBI Card Elite',
  'Paytm',
  'ICICI Amazon Pay',
  'Axis OD',
  'Union Bank',
];

SyntheticCsv buildSyntheticCsv({
  int rows = 6500,
  bool withAccountType = false,
  int seed = 7,
}) {
  final rnd = Random(seed);
  const categories = [
    'Groceries', 'Dining', 'Fuel', 'Rent', 'Salary', 'Movies', 'Medicines',
    'Travel', 'Gifts', 'Interest',
  ];
  const tagPool = ['trip', 'office', 'family', 'urgent', 'gst'];
  String two(int n) => n.toString().padLeft(2, '0');
  String date(DateTime d, int style) {
    final t = '${two(d.hour)}:${two(d.minute)}';
    const mon = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    switch (style % 8) {
      case 0: return '${d.year}-${two(d.month)}-${two(d.day)}';
      case 1: return '${two(d.day)}/${two(d.month)}/${d.year}';
      case 2: return '${two(d.day)}-${two(d.month)}-${d.year}';
      case 3: return '${d.day} ${mon[d.month - 1]} ${d.year}';
      case 4: return '${d.year}-${two(d.month)}-${two(d.day)} $t';
      case 5: return '${two(d.day)}/${two(d.month)}/${d.year} $t';
      case 6: return d.toIso8601String();
      default: return '${d.day} ${mon[d.month - 1]} ${d.year} $t';
    }
  }

  String amount(double v, int style) {
    switch (style % 5) {
      case 0: return v.toStringAsFixed(2);
      case 1: return v >= 1000
          ? '${(v ~/ 1000)},${(v % 1000).toStringAsFixed(0).padLeft(3, '0')}'
          : v.toStringAsFixed(0);
      case 2: return '₹${v.toStringAsFixed(0)}';
      case 3: return ' ${v.toStringAsFixed(0)} ';
      default: return v.toStringAsFixed(0);
    }
  }

  final header = withAccountType
      ? ['ID', 'Date', 'Name', 'Amount', 'Type', 'Category', 'Account',
          'Account_Type', 'Notes', 'From_Account', 'To_Account', 'Tags',
          'Group', 'Frequency']
      : ['ID', 'Date', 'Name', 'Amount', 'Type', 'Category', 'Account',
          'Notes', 'From_Account', 'To_Account', 'Tags', 'Group', 'Frequency'];
  String kindOf(String acc) => switch (acc) {
        'Cash' => 'cash',
        'SBI Card Elite' => 'credit_card',
        'Paytm' => 'wallet',
        'Axis OD' => 'overdraft',
        _ => 'bank',
      };

  List<String> build(Map<String, String> m) {
    final account = m['account'] ?? '';
    final out = <String>[
      m['id']!, m['date']!, m['name']!, m['amount']!, m['type']!,
      m['category']!, account,
      if (withAccountType) account.isEmpty ? '' : kindOf(account),
      m['notes']!, m['from']!, m['to']!, m['tags']!, m['group']!, '',
    ];
    return out;
  }

  final table = <List<String>>[header];
  final expected = <int, ImportReason>{};
  var transfers = 0, copies = 0;
  final ids = <int>[];
  var idCounter = 1;
  for (var i = 0; i < rows; i++) {
    idCounter += 1 + rnd.nextInt(3); // ids skip numbers
    ids.add(idCounter);
  }
  ids.shuffle(rnd); // rows out of order too
  final made = <List<String>>[];

  for (var i = 0; i < rows; i++) {
    final rowNo = i + 2;
    final d = DateTime(2021, 1, 1).add(Duration(
        days: rnd.nextInt(2150), hours: rnd.nextInt(24), minutes: rnd.nextInt(60)));
    final style = rnd.nextInt(80);
    final amt = (rnd.nextInt(200000) + 100) / 100 * (rnd.nextBool() ? 10 : 1);
    final acc = syntheticAccounts[rnd.nextInt(syntheticAccounts.length)];
    final roll = rnd.nextInt(1000);
    final base = <String, String>{
      'id': '${ids[i]}',
      'date': date(d, style),
      'name': rnd.nextInt(10) == 0 ? '' : 'Shop ${rnd.nextInt(400)}',
      'amount': amount(amt.roundToDouble(), style ~/ 8),
      'type': rnd.nextInt(6) == 0 ? 'income' : 'expense',
      'category': rnd.nextInt(20) == 0 ? '' : categories[rnd.nextInt(categories.length)],
      'account': rnd.nextInt(35) == 0 ? '' : acc,
      'notes': rnd.nextInt(20) == 0
          ? 'said "ok", then\nleft, with commas'
          : '',
      'from': '',
      'to': '',
      'tags': rnd.nextInt(5) == 0
          ? {for (var k = 0; k < 1 + rnd.nextInt(3); k++) tagPool[rnd.nextInt(5)]}.join('|')
          : '',
      'group': '',
    };
    if (roll < 15) {
      // Bad rows, one of each kind in rotation.
      switch (roll % 4) {
        case 0:
          base['date'] = const ['yesterday', '31/02/2023', 'N/A', '2023-13-40'][roll % 4 + (i % 4 == 0 ? 0 : 1)];
          expected[rowNo] = ImportReason.dateUnrecognised;
        case 1:
          base['amount'] = const ['abc', '', 'twelve'][i % 3];
          expected[rowNo] = ImportReason.amountInvalid;
        case 2:
          base['type'] = const ['refund', '', 'debit'][i % 3];
          expected[rowNo] = ImportReason.typeInvalid;
        default:
          base['type'] = 'transfer';
          base['from'] = acc;
          base['to'] = '';
          base['account'] = acc;
          base['category'] = '';
          base['name'] = '';
          expected[rowNo] = ImportReason.transferAccountMissing;
      }
    } else if (roll < 100) {
      // Transfer: empty name, empty category, account repeats from_account.
      final to = syntheticAccounts[(syntheticAccounts.indexOf(acc) + 1) % syntheticAccounts.length];
      base
        ..['type'] = 'transfer'
        ..['name'] = ''
        ..['category'] = ''
        ..['account'] = acc
        ..['from'] = acc
        ..['to'] = to;
      transfers++;
    } else if (roll < 125 && made.isNotEmpty) {
      // An exact copy of an earlier row, new id: a real duplicate inside the
      // file. Importing a file twice is what "skip duplicates" is for.
      final src = made[rnd.nextInt(made.length)];
      final copy = List<String>.of(src)..[0] = '${ids[i]}';
      table.add(copy);
      made.add(copy);
      // Copies of a bad row are bad in the same way.
      final srcRow = made.indexOf(src) + 2;
      if (expected.containsKey(srcRow)) {
        expected[rowNo] = expected[srcRow]!;
      } else {
        copies++;
      }
      continue;
    }
    final r = build(base);
    table.add(r);
    made.add(r);
  }
  return SyntheticCsv('﻿${Csv().encode(table)}', expected, rows, transfers, copies);
}

/// Writes the fixture (test/v71/csv/fixtures/synthetic_6500.csv).
File writeSyntheticFixture(String dir, {int rows = 6500}) {
  final f = File('$dir/synthetic_$rows.csv');
  f.createSync(recursive: true);
  f.writeAsStringSync(buildSyntheticCsv(rows: rows).text);
  return f;
}
