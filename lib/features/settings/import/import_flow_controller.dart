import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';

import '../../accounts/data/account.dart';
import '../providers/data_provider.dart';
import '../screens/import_flow_screen.dart';
import 'csv_import_core.dart';
import 'csv_import_engine.dart';

enum ImportStep { loading, unreadable, preview, progress, result }

enum UnreadableKind { notCsv, empty, missingColumn }

class ImportFlowState {
  final ImportStep step;
  final String fileName;
  final int sizeBytes;

  /// Override import: erase everything first (all or nothing).
  final bool override;
  final UnreadableKind? unreadable;
  final ParsedCsv? parsed;
  final ImportPlan? plan;
  final bool skipDuplicates;
  final ImportProgress progress;
  final DateTime? startedAt;
  final ImportOutcome? outcome;

  const ImportFlowState({
    this.step = ImportStep.loading,
    this.fileName = '',
    this.sizeBytes = 0,
    this.override = false,
    this.unreadable,
    this.parsed,
    this.plan,
    this.skipDuplicates = true,
    this.progress = const ImportProgress(),
    this.startedAt,
    this.outcome,
  });

  ImportFlowState copyWith({
    ImportStep? step,
    String? fileName,
    int? sizeBytes,
    bool? override,
    UnreadableKind? unreadable,
    ParsedCsv? parsed,
    ImportPlan? plan,
    bool? skipDuplicates,
    ImportProgress? progress,
    DateTime? startedAt,
    ImportOutcome? outcome,
  }) =>
      ImportFlowState(
        step: step ?? this.step,
        fileName: fileName ?? this.fileName,
        sizeBytes: sizeBytes ?? this.sizeBytes,
        override: override ?? this.override,
        unreadable: unreadable ?? this.unreadable,
        parsed: parsed ?? this.parsed,
        plan: plan ?? this.plan,
        skipDuplicates: skipDuplicates ?? this.skipDuplicates,
        progress: progress ?? this.progress,
        startedAt: startedAt ?? this.startedAt,
        outcome: outcome ?? this.outcome,
      );

  /// Rows the import will write: valid ones, minus duplicates when skipping.
  int get rowsToImport {
    final p = plan;
    if (p == null) return 0;
    final valid = p.parsed.valid.length;
    return valid - (skipDuplicates && !override ? p.duplicateRows.length : 0);
  }
}

/// The CSV import flow: read and validate off the UI isolate, preview,
/// write in batches, result. Nothing is saved before [start].
class ImportFlowNotifier extends AutoDisposeNotifier<ImportFlowState> {
  bool _stop = false;
  bool _paused = false;
  Completer<void>? _resume;
  DateTime _lastEmit = DateTime.fromMillisecondsSinceEpoch(0);

  /// Progress is pushed to the UI at most this often.
  static const throttle = Duration(milliseconds: 250);

  @override
  ImportFlowState build() => const ImportFlowState();

  Future<void> open(ImportFlowArgs a) async {
    state = ImportFlowState(
      fileName: a.fileName,
      sizeBytes: a.sizeBytes,
      override: a.override,
    );
    final isCsvName = a.fileName.toLowerCase().endsWith('.csv') ||
        a.fileName.toLowerCase().endsWith('.txt');
    if (!isCsvName) {
      state = state.copyWith(
          step: ImportStep.unreadable, unreadable: UnreadableKind.notCsv);
      return;
    }
    try {
      final parsed = await parseCsvFile(a.path);
      if (parsed.missing.isNotEmpty && parsed.headers.isEmpty) {
        state = state.copyWith(
            step: ImportStep.unreadable,
            unreadable: UnreadableKind.empty,
            parsed: parsed);
        return;
      }
      if (parsed.missing.isNotEmpty) {
        state = state.copyWith(
            step: ImportStep.unreadable,
            unreadable: UnreadableKind.missingColumn,
            parsed: parsed);
        return;
      }
      if (parsed.rows.isEmpty) {
        state = state.copyWith(
            step: ImportStep.unreadable,
            unreadable: UnreadableKind.empty,
            parsed: parsed);
        return;
      }
      final plan = await buildImportPlan(_isar, parsed, clean: a.override);
      state = state.copyWith(
        step: ImportStep.preview,
        parsed: parsed,
        plan: plan,
        skipDuplicates: plan.duplicateRows.isNotEmpty,
      );
    } on NotCsvException {
      state = state.copyWith(
          step: ImportStep.unreadable, unreadable: UnreadableKind.notCsv);
    }
  }

  Isar get _isar => ref.read(dataServiceProvider).isar;

  /// "Choose another file": the same picker as the import sheet.
  Future<void> chooseAnother() async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
    );
    final path = picked?.path;
    if (path == null) return;
    await open(ImportFlowArgs(
      path: path,
      fileName: picked!.name,
      sizeBytes: File(path).lengthSync(),
      override: state.override,
    ));
  }

  void setSkipDuplicates(bool v) => state = state.copyWith(skipDuplicates: v);

  // ---- Account edits (preview only; nothing is saved) ----

  void setAccountKind(String key, AccountKind kind) {
    final p = state.plan!;
    final a = p.planFor(key)!;
    state = state.copyWith(
        plan: p.withAccount(a.copyWith(kind: kind, guessed: false)));
  }

  /// Rows go into [account]; it brings its own type, so the guess warning goes.
  void useExistingAccount(String key, Account account) {
    final p = state.plan!;
    state = state.copyWith(
      plan: p.withAccount(p.planFor(key)!.copyWith(
            kind: accountKindOf(account),
            guessed: false,
            matchId: account.id,
            matchName: account.name,
            autoMatched: false,
          )),
    );
  }

  void useNewAccount(String key) {
    final p = state.plan!;
    state = state.copyWith(
      plan: p.withAccount(p.planFor(key)!.copyWith(
            matchId: null,
            matchName: null,
            autoMatched: false,
          )),
    );
  }

  // ---- Import ----

  void requestStop() => _stop = true;

  /// The app went to the background: the loop waits between batches (no
  /// background service runs Dart import work, and Android may kill a
  /// backgrounded process mid-write).
  void setPaused(bool v) {
    if (v == _paused) return;
    _paused = v;
    if (!v) {
      _resume?.complete();
      _resume = null;
    }
  }

  Future<void> _gate() async {
    if (!_paused) return;
    _resume ??= Completer<void>();
    await _resume!.future;
  }

  void _emit(ImportProgress p, {bool force = false}) {
    final now = DateTime.now();
    if (force || now.difference(_lastEmit) >= throttle) {
      _lastEmit = now;
      state = state.copyWith(progress: p);
    }
  }

  Future<void> start() async {
    final plan = state.plan;
    if (plan == null || state.step != ImportStep.preview) return;
    _stop = false;
    state = state.copyWith(
      step: ImportStep.progress,
      startedAt: DateTime.now(),
      progress: ImportProgress(total: plan.parsed.rows.length),
    );
    final outcome = await runCsvImport(
      _isar,
      plan,
      skipDuplicates: state.skipDuplicates && !state.override,
      atomic: state.override,
      shouldStop: () => _stop,
      paused: _gate,
      onProgress: _emit,
    );
    if (!outcome.rolledBack) {
      await ref.read(dataControllerProvider.notifier).afterCsvImport();
    }
    state = state.copyWith(step: ImportStep.result, outcome: outcome);
  }
}

final importFlowProvider =
    NotifierProvider.autoDispose<ImportFlowNotifier, ImportFlowState>(
        ImportFlowNotifier.new);
