import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/locale_font.dart';
import '../../../shared/widgets/timed_snackbar.dart';
import '../../../core/services/save_file_service.dart';
import '../import/csv_import_core.dart';
import '../import/import_files.dart';
import '../import/import_flow_controller.dart';
import '../import/import_views.dart';
import '../providers/data_provider.dart';

/// What the import sheet hands the flow after a file is picked.
class ImportFlowArgs {
  final String path;
  final String fileName;
  final int sizeBytes;

  /// "Override existing data" was on: erase everything first, all or nothing.
  final bool override;
  const ImportFlowArgs({
    required this.path,
    required this.fileName,
    required this.sizeBytes,
    this.override = false,
  });
}

/// v7.1.0 CSV import flow: preview, progress, result. Nothing is saved
/// before "Import N rows". Background decision: the import stays on screen;
/// when the app goes to the background the loop pauses between batches and
/// resumes on return.
class ImportFlowScreen extends ConsumerStatefulWidget {
  final ImportFlowArgs args;
  const ImportFlowScreen({super.key, required this.args});

  @override
  ConsumerState<ImportFlowScreen> createState() => _ImportFlowScreenState();
}

class _ImportFlowScreenState extends ConsumerState<ImportFlowScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(
        () => ref.read(importFlowProvider.notifier).open(widget.args));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    ref.read(importFlowProvider.notifier).setPaused(
        s == AppLifecycleState.paused || s == AppLifecycleState.hidden);
  }

  Future<void> _confirmStop() async {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final st = ref.read(importFlowProvider);
    final p = st.progress;
    final body = st.override
        ? l.csvImpStopBodyAtomic
        : l.csvImpStopBody(fmtInt(p.imported), fmtInt(p.total - p.done), p.imported);
    final stop = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.csvImpStopTitle, style: localeFont(fontWeight: FontWeight.w600)),
        content: Text(body, style: localeFont()),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.csvImpKeepGoing, style: localeFont())),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.csvImpStopBtn, style: localeFont(color: cs.error))),
        ],
      ),
    );
    if (stop == true) ref.read(importFlowProvider.notifier).requestStop();
  }

  Future<void> _downloadFailed() async {
    final st = ref.read(importFlowProvider);
    final csv = buildFailedRowsCsv(st.parsed!.headers, st.outcome!.failed);
    final r = await saveCsvFile(context,
        csv: csv,
        fileName: 'kuber_failed_rows.csv',
        dialogTitle: context.l10n.csvImpDownloadFailed);
    if (mounted && r == SaveFileResult.saved) {
      showKuberSnackBar(context, context.l10n.csvImpSaved);
    }
  }

  Future<void> _downloadTemplate() async {
    final csv = ref.read(dataServiceProvider).templateCsv();
    final r = await saveCsvFile(context,
        csv: csv,
        fileName: 'kuber_template.csv',
        dialogTitle: context.l10n.downloadTemplate);
    if (mounted && r == SaveFileResult.saved) {
      showKuberSnackBar(context, context.l10n.fileSaved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final st = ref.watch(importFlowProvider);
    final n = ref.read(importFlowProvider.notifier);
    return PopScope(
      // The import cannot be left by accident: Stop asks first.
      canPop: st.step != ImportStep.progress,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmStop();
      },
      child: ImportFlowView(
        state: st,
        actions: ImportFlowActions(
          onCancel: () => context.pop(),
          onImport: n.start,
          onStop: _confirmStop,
          onHistory: () => context.go('/history'),
          onDone: () => context.pop(),
          onChooseAnother: n.chooseAnother,
          onDownloadTemplate: _downloadTemplate,
          onDownloadFailed: _downloadFailed,
          onSkipChanged: n.setSkipDuplicates,
        ),
      ),
    );
  }
}
