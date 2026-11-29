import 'package:isar_community/isar.dart';

import '../../../core/utils/color_palette.dart';
import '../../accounts/data/account.dart';
import '../../categories/data/category.dart';
import '../../categories/data/category_group.dart';
import '../../pro/trial/trial_store.dart' show clearKeepingEntitlement;
import '../../tags/data/tag.dart';
import '../../tags/data/transaction_tag.dart';
import '../../transactions/data/transaction.dart';
import '../../transactions/helpers/transaction_display.dart';
import '../../transactions/services/suggestion_service.dart';
import 'csv_import_core.dart';

// v7.1.0 CSV import, the Isar half: the preview plan (reads only) and the
// batched write (C4). Parsing and validation already happened in
// csv_import_core.dart.

/// The user stopped the import inside an all-or-nothing write.
class ImportCancelled implements Exception {
  const ImportCancelled();
  static const message = 'cancelled';
}

/// Rows per write transaction (json_backup_service chunks at 500 too).
const kImportBatch = 500;

/// How a file account will be created or matched.
class AccountPlan {
  final String key;
  final String name;
  final int rows;
  final AccountKind kind;

  /// The type was guessed from the name, not read from the file or taken from
  /// an existing account.
  final bool guessed;

  /// The word that decided the guess ("Card" in "SBI Card Elite").
  final String? guessWord;

  /// The user's account these rows go into; null = Kuber creates a new one.
  final int? matchId;
  final String? matchName;

  /// Matched by an exact name (not picked by the user).
  final bool autoMatched;

  const AccountPlan({
    required this.key,
    required this.name,
    required this.rows,
    required this.kind,
    required this.guessed,
    this.guessWord,
    this.matchId,
    this.matchName,
    this.autoMatched = false,
  });

  AccountPlan copyWith({
    AccountKind? kind,
    bool? guessed,
    Object? matchId = _keep,
    Object? matchName = _keep,
    bool? autoMatched,
  }) =>
      AccountPlan(
        key: key,
        name: name,
        rows: rows,
        kind: kind ?? this.kind,
        guessed: guessed ?? this.guessed,
        guessWord: guessWord,
        matchId: identical(matchId, _keep) ? this.matchId : matchId as int?,
        matchName:
            identical(matchName, _keep) ? this.matchName : matchName as String?,
        autoMatched: autoMatched ?? this.autoMatched,
      );
}

const Object _keep = Object();

AccountKind accountKindOf(Account a) {
  if (a.isCreditCard || a.type == 'credit' || a.type == 'card') {
    return AccountKind.creditCard;
  }
  switch (a.type) {
    case 'cash':
      return AccountKind.cash;
    case 'wallet':
      return AccountKind.wallet;
    case 'overdraft':
      return AccountKind.overdraft;
  }
  return AccountKind.bank;
}

/// The app has no "credit card" type string: a card is `bank` + isCreditCard
/// (what the account form saves). `wallet` is already shown by the account
/// screens, so it is stored as is.
Account newAccountFor(String name, AccountKind kind) => Account()
  ..name = name
  ..type = switch (kind) {
    AccountKind.cash => 'cash',
    AccountKind.wallet => 'wallet',
    AccountKind.overdraft => 'overdraft',
    _ => 'bank',
  }
  ..isCreditCard = kind == AccountKind.creditCard
  ..icon = switch (kind) {
    AccountKind.cash => 'payments',
    AccountKind.wallet => 'account_balance_wallet',
    AccountKind.creditCard => 'credit_card',
    _ => 'account_balance',
  }
  ..colorValue = AppColorPalette.getRandomColor();

int _dayKey(DateTime d) => d.year * 10000 + d.month * 100 + d.day;
String _saved(DateTime d, double amount, int accountId) =>
    '${_dayKey(d)}|${(amount * 100).round()}|$accountId';

/// Everything the preview shows, built without writing anything.
class ImportPlan {
  final ParsedCsv parsed;
  final List<AccountPlan> accounts;

  /// Your accounts, for "An account I already have".
  final List<Account> existingAccounts;
  /// Saved transactions per day|amount|account key (a count, so each saved
  /// one can match only one row of the file).
  final Map<String, int> _savedKeys;
  final List<String> newCategories;
  final int existingCategories;
  final int newTags;
  final int existingTags;

  /// Override import: everything saved is erased first, so nothing is
  /// matched, no duplicates.
  final bool clean;

  ImportPlan({
    required this.parsed,
    required this.accounts,
    required this.existingAccounts,
    required Map<String, int> savedKeys,
    required this.newCategories,
    required this.existingCategories,
    required this.newTags,
    required this.existingTags,
    required this.clean,
  }) : _savedKeys = savedKeys;

  ImportPlan withAccount(AccountPlan next) => ImportPlan(
        parsed: parsed,
        accounts: [for (final a in accounts) a.key == next.key ? next : a],
        existingAccounts: existingAccounts,
        savedKeys: _savedKeys,
        newCategories: newCategories,
        existingCategories: existingCategories,
        newTags: newTags,
        existingTags: existingTags,
        clean: clean,
      );

  AccountPlan? planFor(String name) {
    final k = name.toLowerCase();
    for (final a in accounts) {
      if (a.key == k) return a;
    }
    return null;
  }

  int get guessedCount => accounts.where((a) => a.guessed).length;

  Set<int>? _dups;

  /// Row numbers of possible duplicates: same day, amount and account as an
  /// already saved transaction. Never two rows of this file against each
  /// other, never the two legs of one transfer, ids are ignored. A transfer
  /// needs both legs saved.
  Set<int> get duplicateRows => _dups ??= _computeDups();

  Set<int> _computeDups() {
    if (_savedKeys.isEmpty) return const {};
    final left = Map<String, int>.of(_savedKeys);
    bool has(String k) => (left[k] ?? 0) > 0;
    void take(String k) => left[k] = left[k]! - 1;
    final out = <int>{};
    for (final r in parsed.valid) {
      if (r.isTransfer) {
        final a = planFor(r.from)?.matchId, b = planFor(r.to)?.matchId;
        if (a == null || b == null) continue;
        final ka = _saved(r.date!, r.amount, a), kb = _saved(r.date!, r.amount, b);
        if (has(ka) && has(kb)) {
          take(ka);
          take(kb);
          out.add(r.rowNumber);
        }
      } else {
        final a = planFor(r.account)?.matchId;
        if (a == null) continue;
        final k = _saved(r.date!, r.amount, a);
        if (has(k)) {
          take(k);
          out.add(r.rowNumber);
        }
      }
    }
    return out;
  }

  // Summary numbers.
  int get expenses => parsed.valid.where((r) => !r.isTransfer && r.type == 'expense').length;
  int get incomes => parsed.valid.where((r) => !r.isTransfer && r.type == 'income').length;
  int get transfers => parsed.valid.where((r) => r.isTransfer).length;
  DateTime? get firstDate => _range().$1;
  DateTime? get lastDate => _range().$2;
  (DateTime?, DateTime?) _range() {
    DateTime? lo, hi;
    for (final r in parsed.valid) {
      if (lo == null || r.date!.isBefore(lo)) lo = r.date;
      if (hi == null || r.date!.isAfter(hi)) hi = r.date;
    }
    return (lo, hi);
  }
}

/// Reads what the preview needs. Nothing is written.
Future<ImportPlan> buildImportPlan(
  Isar isar,
  ParsedCsv parsed, {
  bool clean = false,
}) async {
  final accounts = clean ? <Account>[] : await isar.accounts.where().findAll();
  final byName = {for (final a in accounts) a.name.toLowerCase(): a};

  final plans = <AccountPlan>[];
  for (final f in parsed.accounts) {
    final hit = byName[f.key];
    if (hit != null) {
      plans.add(AccountPlan(
        key: f.key,
        name: f.name,
        rows: f.rows,
        kind: accountKindOf(hit),
        guessed: false,
        matchId: hit.id,
        matchName: hit.name,
        autoMatched: true,
      ));
    } else {
      final guess = guessAccountKind(f.name);
      plans.add(AccountPlan(
        key: f.key,
        name: f.name,
        rows: f.rows,
        kind: f.explicitKind ?? guess.kind,
        guessed: f.explicitKind == null,
        guessWord: f.explicitKind == null ? guess.word : null,
      ));
    }
  }

  // Categories and tags: existing vs new.
  final catNames = clean
      ? <String>{}
      : {for (final c in await isar.categorys.where().findAll()) c.name.toLowerCase()};
  final newCats = <String, String>{};
  final fileTags = <String>{};
  for (final r in parsed.valid) {
    if (!r.isTransfer) newCats.putIfAbsent(r.category.toLowerCase(), () => r.category);
    for (final t in r.tags) {
      final n = Tag.normalize(t);
      if (n.isNotEmpty) fileTags.add(n);
    }
  }
  var existingCats = 0;
  final created = <String>[];
  newCats.forEach((k, v) {
    if (catNames.contains(k)) {
      existingCats++;
    } else {
      created.add(v);
    }
  });
  final tagNames = clean
      ? <String>{}
      : {for (final t in await isar.tags.where().findAll()) t.name};
  final existingTags = fileTags.where(tagNames.contains).length;

  // Saved transactions inside the file's date window, as day|amount|account.
  final keys = <String, int>{};
  if (!clean && plans.any((p) => p.matchId != null)) {
    DateTime? lo, hi;
    for (final r in parsed.valid) {
      if (lo == null || r.date!.isBefore(lo)) lo = r.date;
      if (hi == null || r.date!.isAfter(hi)) hi = r.date;
    }
    if (lo != null && hi != null) {
      final saved = await isar.transactions
          .filter()
          .createdAtBetween(DateTime(lo.year, lo.month, lo.day),
              DateTime(hi.year, hi.month, hi.day, 23, 59, 59, 999))
          .findAll();
      for (final t in saved) {
        final id = int.tryParse(t.accountId);
        if (id != null) {
          keys.update(_saved(t.createdAt, t.amount, id), (n) => n + 1,
              ifAbsent: () => 1);
        }
      }
    }
  }

  return ImportPlan(
    parsed: parsed,
    accounts: plans,
    existingAccounts: accounts,
    savedKeys: keys,
    newCategories: created,
    existingCategories: existingCats,
    newTags: fileTags.length - existingTags,
    existingTags: existingTags,
    clean: clean,
  );
}

class ImportProgress {
  final int done;
  final int total;
  final int imported;
  final int duplicates;
  final int failed;
  const ImportProgress(
      {this.done = 0,
      this.total = 0,
      this.imported = 0,
      this.duplicates = 0,
      this.failed = 0});
}

class ImportOutcome {
  final int imported;
  final int duplicates;

  /// Rows that could not be imported, each with its reason.
  final List<ParsedRow> failed;

  /// Imported with a guessed account type (account_type was not recognised).
  final List<ParsedRow> warnings;
  final int notImported;
  final bool stopped;

  /// An all-or-nothing import that was stopped: nothing was written.
  final bool rolledBack;
  final String? error;

  const ImportOutcome({
    required this.imported,
    required this.duplicates,
    required this.failed,
    this.warnings = const [],
    this.notImported = 0,
    this.stopped = false,
    this.rolledBack = false,
    this.error,
  });
}

typedef ProgressSink = void Function(ImportProgress p);

/// Writes the plan.
///
/// Merge: new accounts / categories / tags in one small write, then batches
/// of [kImportBatch] rows, each its own write (a stop keeps what is in).
/// [atomic] (override, DataService.importData): one write for everything,
/// a stop or an error rolls it all back.
/// [paused] is awaited between batches (the app is in the background).
Future<ImportOutcome> runCsvImport(
  Isar isar,
  ImportPlan plan, {
  bool skipDuplicates = false,
  bool atomic = false,
  ProgressSink? onProgress,
  bool Function()? shouldStop,
  Future<void> Function()? paused,
}) async {
  final parsed = plan.parsed;
  final failed = parsed.failed.toList();
  final dups = skipDuplicates ? plan.duplicateRows : const <int>{};
  final rows = [
    for (final r in parsed.valid)
      if (!dups.contains(r.rowNumber)) r
  ];
  final warnings = [for (final r in rows) if (r.accountTypeInvalid) r];
  final total = parsed.rows.length;
  var done = failed.length + dups.length;
  var imported = 0;
  void report() => onProgress?.call(ImportProgress(
      done: done,
      total: total,
      imported: imported,
      duplicates: dups.length,
      failed: failed.length));
  report();

  var stopped = false;
  ImportOutcome outcome({bool rolledBack = false, String? error}) =>
      ImportOutcome(
        imported: rolledBack ? 0 : imported,
        duplicates: dups.length,
        failed: failed,
        warnings: rolledBack ? const [] : warnings,
        notImported: stopped ? rows.length - imported : 0,
        stopped: stopped,
        rolledBack: rolledBack,
        error: error,
      );

  late _Maps maps;
  final now = DateTime.now();

  // Builds and writes one slice. Runs inside a writeTxn.
  Future<void> writeSlice(List<ParsedRow> slice) async {
    final txs = <Transaction>[];
    final tagsOf = <int, List<String>>{}; // index in txs -> tag names
    for (final r in slice) {
      if (r.isTransfer) {
        final id = newTransferId();
        final from = maps.accountId(r.from), to = maps.accountId(r.to);
        if (r.tags.isNotEmpty) tagsOf[txs.length] = r.tags;
        txs.add(_tx(r, now)
          ..type = 'expense'
          ..accountId = '$from'
          ..categoryId = ''
          ..isTransfer = true
          ..transferId = id);
        txs.add(_tx(r, now)
          ..type = 'income'
          ..accountId = '$to'
          ..categoryId = ''
          ..isTransfer = true
          ..transferId = id);
      } else {
        if (r.tags.isNotEmpty) tagsOf[txs.length] = r.tags;
        txs.add(_tx(r, now)
          ..type = r.type
          ..accountId = '${maps.accountId(r.account)}'
          ..categoryId = '${maps.categoryId(r.category)}');
      }
    }
    final ids = await isar.transactions.putAll(txs);
    final links = <TransactionTag>[];
    tagsOf.forEach((i, names) {
      final seen = <int>{};
      for (final n in names) {
        final tagId = maps.tagIds[Tag.normalize(n)];
        if (tagId != null && seen.add(tagId)) {
          links.add(TransactionTag()
            ..transactionId = ids[i]
            ..tagId = tagId);
        }
      }
    });
    if (links.isNotEmpty) await isar.transactionTags.putAll(links);
  }

  /// Slices [rows] into batches; [wrap] runs one batch (in its own write for
  /// merge, inside the big one for atomic).
  Future<void> loop(Future<void> Function(Future<void> Function()) wrap) async {
    for (var i = 0; i < rows.length; i += kImportBatch) {
      if (shouldStop?.call() ?? false) {
        stopped = true;
        return;
      }
      await paused?.call();
      final slice =
          rows.sublist(i, i + kImportBatch > rows.length ? rows.length : i + kImportBatch);
      await wrap(() => writeSlice(slice));
      imported += slice.length;
      done += slice.length;
      report();
      // Let the UI take a frame between batches.
      await Future<void>.delayed(Duration.zero);
    }
  }

  try {
    if (atomic) {
      await isar.writeTxn(() async {
        if (plan.clean) await clearKeepingEntitlement(isar);
        maps = await _prepare(isar, plan, rows);
        await loop((body) => body());
        if (stopped) throw const ImportCancelled();
      });
    } else {
      await isar.writeTxn(() async => maps = await _prepare(isar, plan, rows));
      await loop((body) => isar.writeTxn(body));
    }
  } on ImportCancelled {
    return outcome(rolledBack: true);
  } catch (e) {
    return outcome(error: e.toString());
  }

  await _refreshSuggestions(isar, rows);
  return outcome();
}

Transaction _tx(ParsedRow r, DateTime now) => Transaction()
  ..id = Isar.autoIncrement
  ..name = r.name
  ..nameLower = r.name.toLowerCase()
  ..amount = r.amount
  ..notes = r.notes.isEmpty ? null : r.notes
  ..createdAt = r.date!
  ..updatedAt = now;

Future<void> _refreshSuggestions(Isar isar, List<ParsedRow> rows) async {
  final named = rows.where((r) => !r.isTransfer && r.name.isNotEmpty).length;
  if (named == 0) return;
  // One pass over the table beats a write per row once there are many.
  if (named > 200) {
    await SuggestionService(isar).rebuildAll();
  }
}

class _Maps {
  final Map<String, int> accounts = {};
  final Map<String, int> categories = {};
  final Map<String, int> tagIds = {};
  int accountId(String name) => accounts[name.toLowerCase()]!;
  int categoryId(String name) => categories[name.toLowerCase()]!;
}

/// Creates the accounts, categories, groups and tags the rows need (and only
/// those) and returns name -> id maps. Runs inside a writeTxn.
Future<_Maps> _prepare(Isar isar, ImportPlan plan, List<ParsedRow> rows) async {
  final m = _Maps();

  // Accounts.
  final used = <String>{};
  for (final r in rows) {
    if (r.isTransfer) {
      used..add(r.from.toLowerCase())..add(r.to.toLowerCase());
    } else {
      used.add(r.account.toLowerCase());
    }
  }
  for (final key in used) {
    final p = plan.planFor(key);
    if (p == null) continue; // unreachable: every used name is in the plan
    Account? acc = p.matchId == null || plan.clean
        ? null
        : await isar.accounts.get(p.matchId!);
    if (acc == null) {
      acc = newAccountFor(p.name, p.kind);
      await isar.accounts.put(acc);
    } else if (acc.colorValue == null) {
      acc.colorValue = AppColorPalette.getRandomColor();
      await isar.accounts.put(acc);
    }
    m.accounts[key] = acc.id;
  }

  // Groups and categories (an empty category was already defaulted to
  // "Other" by the parser; a category named "" is never created).
  final groups = {
    for (final g in await isar.categoryGroups.where().findAll())
      g.name.toLowerCase(): g
  };
  final cats = plan.clean
      ? <String, Category>{}
      : {
          for (final c in await isar.categorys.where().findAll())
            c.name.toLowerCase(): c
        };
  for (final r in rows) {
    if (r.isTransfer) continue;
    CategoryGroup? group;
    if (r.group.isNotEmpty) {
      group = groups[r.group.toLowerCase()];
      if (group == null) {
        group = CategoryGroup()..name = r.group;
        await isar.categoryGroups.put(group);
        groups[r.group.toLowerCase()] = group;
      }
    }
    final key = r.category.toLowerCase();
    var cat = cats[key];
    if (cat == null) {
      cat = Category()
        ..name = r.category
        ..icon = 'category'
        ..colorValue = AppColorPalette.getRandomColor()
        ..type = r.type
        ..groupId = group?.id;
      await isar.categorys.put(cat);
      cats[key] = cat;
    } else {
      var changed = false;
      if (cat.colorValue == 0xFF90A4AE) {
        cat.colorValue = AppColorPalette.getRandomColor();
        changed = true;
      }
      if (group != null && cat.groupId == null) {
        cat.groupId = group.id;
        changed = true;
      }
      if (changed) await isar.categorys.put(cat);
    }
    m.categories[key] = cat.id;
  }

  // Tags.
  final existing = plan.clean
      ? <String, Tag>{}
      : {for (final t in await isar.tags.where().findAll()) t.name: t};
  for (final r in rows) {
    for (final raw in r.tags) {
      final n = Tag.normalize(raw);
      if (n.isEmpty || m.tagIds.containsKey(n)) continue;
      var tag = existing[n];
      if (tag == null) {
        tag = Tag()
          ..name = n
          ..createdAt = DateTime.now();
        await isar.tags.put(tag);
        existing[n] = tag;
      }
      m.tagIds[n] = tag.id;
    }
  }
  return m;
}
