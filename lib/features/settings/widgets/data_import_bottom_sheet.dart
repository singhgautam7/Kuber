import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../screens/import_flow_screen.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/services/save_file_service.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/timed_snackbar.dart';
import '../providers/data_provider.dart';
import 'settings_widgets.dart';
import '../../../shared/widgets/kuber_shape_loader.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

// ---------------------------------------------------------------------------
// Show helper
// ---------------------------------------------------------------------------

void showDataImportBottomSheet(BuildContext context, {bool json = false}) {
  showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    builder: (_) => DataImportBottomSheet(json: json),
  );
}

// ---------------------------------------------------------------------------
// Formats
// ---------------------------------------------------------------------------

enum _ImportFmt { csv, json }

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

class DataImportBottomSheet extends ConsumerStatefulWidget {
  /// Starts on the JSON option (Restore, Import Kuber file).
  final bool json;
  const DataImportBottomSheet({super.key, this.json = false});

  @override
  ConsumerState<DataImportBottomSheet> createState() =>
      _DataImportBottomSheetState();
}

class _DataImportBottomSheetState extends ConsumerState<DataImportBottomSheet> {
  late _ImportFmt _format = widget.json ? _ImportFmt.json : _ImportFmt.csv;
  bool _override = false;
  bool _isDownloadingTemplate = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final viewPadding = MediaQuery.of(context).viewPadding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(
        KuberSpace.xl,
        KuberSpace.lg,
        KuberSpace.xl,
        viewPadding > 0 ? viewPadding + KuberSpace.lg : KuberSpace.xxl,
      ),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: cs.onSurfaceVariant.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(KuberShape.full),
            ),
          ),
          const SizedBox(height: KuberSpace.lg),

          // Close button
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Material(
                color: cs.surfaceContainerHigh,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: KuberInkWell(
                  onTap: () => Navigator.pop(context),
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Icon(
                    Icons.close,
                    size: 18,
                    color: cs.onSurfaceVariant,
                  ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: KuberSpace.sm),

          _buildOptions(cs),
        ],
      ),
    );
  }

  // ---- Options ---------------------------------------------------------------

  Widget _buildOptions(ColorScheme cs) {
    final isCsv = _format == _ImportFmt.csv;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            context.l10n.dataImportTitle,
            style: localeFont(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: cs.onSurface,
              letterSpacing: -0.3,
            ),
          ),
        ),
        const SizedBox(height: KuberSpace.xl),

        Text(
          context.l10n.selectFormat,
          style: localeFont(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: cs.onSurfaceVariant,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: KuberSpace.md),
        SettingsCardSelector<_ImportFmt>(
          options: [
            SelectorOption(
              value: _ImportFmt.csv,
              label: 'CSV',
              subtitle: context.l10n.spreadsheetLabel,
              icon: Icons.description_outlined,
            ),
            SelectorOption(
              value: _ImportFmt.json,
              label: 'JSON',
              subtitle: context.l10n.backupUpper,
              icon: Icons.data_object_rounded,
            ),
          ],
          selectedValue: _format,
          onSelected: (val) => setState(() {
            _format = val;
            _override = false;
          }),
        ),
        const SizedBox(height: KuberSpace.lg),

        if (isCsv) _buildCsvOptions(cs) else _buildJsonDanger(cs),
        const SizedBox(height: KuberSpace.xl),

        AppButton(
          label: context.l10n.selectFileImport,
          icon: Icons.folder_open_outlined,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: _startImport,
        ),
      ],
    );
  }

  Widget _buildCsvOptions(ColorScheme cs) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Override toggle card
        Container(
          padding: const EdgeInsets.all(KuberSpace.lg),
          decoration: BoxDecoration(
            color: cs.surfaceContainer,
            borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.overrideExistingData,
                      style: localeFont(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: cs.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _override
                          ? context.l10n.importWipeDesc
                          : context.l10n.importMergeDesc,
                      style: localeFont(
                        fontSize: 11,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.8),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: KuberSpace.md),
              Switch.adaptive(
                value: _override,
                onChanged: (val) => setState(() => _override = val),
                activeTrackColor: cs.error,
              ),
            ],
          ),
        ),
        if (_override) ...[
          const SizedBox(height: KuberSpace.md),
          _buildDangerChip(cs, context.l10n.importWipeWarning),
        ] else ...[
          const SizedBox(height: KuberSpace.md),
          _buildInfoChip(cs, context.l10n.importMergeChip),
        ],
        const SizedBox(height: KuberSpace.lg),
        _buildTemplateCard(cs),
      ],
    );
  }

  Widget _buildJsonDanger(ColorScheme cs) {
    return _buildDangerChip(cs, context.l10n.importReplaceWarning);
  }

  Widget _buildDangerChip(ColorScheme cs, String message) {
    return Container(
      padding: const EdgeInsets.all(KuberSpace.lg),
      decoration: BoxDecoration(
        color: cs.error.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
        border: Border.all(color: cs.error.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, size: 18, color: cs.error),
          const SizedBox(width: KuberSpace.md),
          Expanded(
            child: Text(
              message,
              style: localeFont(fontSize: 12, color: cs.error, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(ColorScheme cs, String message) {
    return Container(
      padding: const EdgeInsets.all(KuberSpace.lg),
      decoration: BoxDecoration(
        color: cs.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
        border: Border.all(color: cs.primary.withValues(alpha: 0.12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 18, color: cs.primary),
          const SizedBox(width: KuberSpace.md),
          Expanded(
            child: Text(
              message,
              style: localeFont(
                fontSize: 12,
                color: cs.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTemplateCard(ColorScheme cs) {
    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header strip
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: KuberSpace.lg,
              vertical: KuberSpace.md,
            ),
            decoration: BoxDecoration(
              color: cs.secondaryContainer.withValues(alpha: 0.3),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(KuberShape.medium),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.swap_horiz_rounded, size: 16, color: cs.primary),
                const SizedBox(width: KuberSpace.sm),
                Text(
                  'MIGRATING FROM ANOTHER APP?',
                  style: localeFont(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: cs.primary,
                    letterSpacing: 0.6,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(KuberSpace.lg),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.downloadTemplate,
                        style: localeFont(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        context.l10n.downloadTemplateDesc,
                        style: localeFont(
                          fontSize: 11,
                          color: cs.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: KuberSpace.md),
                _isDownloadingTemplate
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: KuberShapeLoader(size: 20, color: cs.primary),
                      )
                    : Material(
                        color: cs.secondaryContainer.withValues(alpha: 0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            KuberShape.largeIncreased,
                          ),
                          side: BorderSide(
                            color: cs.primary.withValues(alpha: 0.2),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: KuberInkWell(
                          onTap: _downloadTemplate,
                          child: Padding(
                            padding: const EdgeInsets.all(KuberSpace.sm),
                            child: Icon(
                              Icons.download_rounded,
                              size: 20,
                              color: cs.primary,
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadTemplate() async {
    setState(() => _isDownloadingTemplate = true);
    try {
      final csv = ref.read(dataServiceProvider).templateCsv();
      final result = await saveUserFile(
        context,
        bytes: Uint8List.fromList([0xEF, 0xBB, 0xBF, ...utf8.encode(csv)]),
        fileName: 'kuber_template.csv',
        extensions: const ['csv'],
        dialogTitle: context.l10n.downloadTemplate,
      );
      if (mounted && result == SaveFileResult.saved) {
        showKuberSnackBar(context, context.l10n.fileSaved);
      }
    } finally {
      if (mounted) setState(() => _isDownloadingTemplate = false);
    }
  }

  // ---- Logic -----------------------------------------------------------------

  Future<void> _startImport() async {
    final ext = _format == _ImportFmt.csv ? 'csv' : 'json';
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: [ext],
    );

    final filePath = picked?.path;
    if (filePath == null) return;

    if (!mounted) return;
    if (_format == _ImportFmt.csv) {
      // v7.1.0: CSV goes through the preview / progress / result flow.
      final router = GoRouter.of(context);
      final size = await File(filePath).length();
      if (!mounted) return;
      final override = _override;
      Navigator.of(context).pop();
      router.push('/more/data/import',
          extra: ImportFlowArgs(
            path: filePath,
            fileName: picked?.name ?? filePath.split('/').last,
            sizeBytes: size,
            override: override,
          ));
      return;
    }

    final content = await File(filePath).readAsString();

    if (!mounted) return;
    // Close the sheet and let DataManagementScreen show the full-screen loader
    Navigator.of(context).pop();

    ref
        .read(dataControllerProvider.notifier)
        .runImport(
          content,
          isJson: _format == _ImportFmt.json,
          override: _override,
        );
  }
}
