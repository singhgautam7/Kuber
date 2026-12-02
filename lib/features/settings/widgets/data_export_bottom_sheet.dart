import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/motion/motion.dart';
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

void showDataExportBottomSheet(BuildContext context) {
  showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const DataExportBottomSheet(),
  );
}

// ---------------------------------------------------------------------------
// Formats
// ---------------------------------------------------------------------------

enum _ExportFmt { csv, json }

enum _Stage { options, progress, complete, error }

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

class DataExportBottomSheet extends ConsumerStatefulWidget {
  const DataExportBottomSheet({super.key});

  @override
  ConsumerState<DataExportBottomSheet> createState() =>
      _DataExportBottomSheetState();
}

class _DataExportBottomSheetState extends ConsumerState<DataExportBottomSheet> {
  _Stage _stage = _Stage.options;
  _ExportFmt _format = _ExportFmt.csv;

  Uint8List? _bytes;
  File? _tempFile;
  String _errorMessage = '';
  bool _isSaving = false;

  @override
  void dispose() {
    try {
      if (_tempFile != null && _tempFile!.existsSync()) {
        _tempFile!.deleteSync();
      }
    } catch (_) {}
    super.dispose();
  }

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

          switch (_stage) {
            _Stage.options => _buildOptions(cs),
            _Stage.progress => _buildProgress(cs),
            _Stage.complete => _buildComplete(cs),
            _Stage.error => _buildError(cs),
          },
        ],
      ),
    );
  }

  // ---- Options ---------------------------------------------------------------

  Widget _buildOptions(ColorScheme cs) {
    final isCsv = _format == _ExportFmt.csv;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            context.l10n.dataExportTitle,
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
          'SELECT FORMAT',
          style: localeFont(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: cs.onSurfaceVariant,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: KuberSpace.md),
        SettingsCardSelector<_ExportFmt>(
          options: [
            SelectorOption(
              value: _ExportFmt.csv,
              label: 'CSV',
              subtitle: context.l10n.spreadsheetLabel,
              icon: Icons.description_outlined,
            ),
            SelectorOption(
              value: _ExportFmt.json,
              label: 'JSON',
              subtitle: context.l10n.backupUpper,
              icon: Icons.data_object_rounded,
            ),
          ],
          selectedValue: _format,
          onSelected: (val) => setState(() => _format = val),
        ),
        const SizedBox(height: KuberSpace.lg),

        // Format info
        Container(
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isCsv
                          ? context.l10n.exportCsvDesc
                          : context.l10n.exportJsonDesc,
                      style: localeFont(
                        fontSize: 12,
                        color: cs.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                    if (isCsv) ...[
                      const SizedBox(height: KuberSpace.sm),
                      Text(
                        context.l10n.saveFileCsvNoViews,
                        style: localeFont(
                          fontSize: 12,
                          color: cs.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: KuberSpace.xl),

        AppButton(
          label: context.l10n.exportLabel,
          icon: Icons.upload_rounded,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: _startExport,
        ),
      ],
    );
  }

  // ---- Progress --------------------------------------------------------------

  Widget _buildProgress(ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: KuberSpace.xxl),
      child: Column(
        children: [
          KuberShapeLoader(size: 40, color: cs.primary),
          const SizedBox(height: KuberSpace.xl),
          Text(
            'Preparing your export…',
            style: localeFont(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // ---- Complete --------------------------------------------------------------

  Widget _buildComplete(ColorScheme cs) {
    final bytes = _bytes;
    final tempFile = _tempFile;
    if (bytes == null || tempFile == null) return const SizedBox.shrink();

    final fileName = tempFile.path.split('/').last;
    final isJson = fileName.toLowerCase().endsWith('.json');

    String sizeText = '-- KB';
    try {
      final len = bytes.length;
      if (len < 1024 * 1024) {
        sizeText = '${(len / 1024).toStringAsFixed(1)} KB';
      } else {
        sizeText = '${(len / (1024 * 1024)).toStringAsFixed(1)} MB';
      }
    } catch (_) {}

    return Column(
      children: [
        _SuccessCheck(color: cs.primary),
        const SizedBox(height: KuberSpace.lg),
        Text(
          context.l10n.exportSuccessful,
          style: localeFont(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          context.l10n.fileReady,
          style: localeFont(fontSize: 14, color: cs.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: KuberSpace.xl),

        // File info card
        Container(
          padding: const EdgeInsets.all(KuberSpace.lg),
          decoration: BoxDecoration(
            color: cs.surfaceContainer,
            borderRadius: BorderRadius.circular(KuberShape.largeIncreased),
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(KuberShape.medium),
                ),
                child: Icon(
                  isJson
                      ? Icons.data_object_rounded
                      : Icons.description_outlined,
                  size: 20,
                  color: cs.primary,
                ),
              ),
              const SizedBox(width: KuberSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fileName,
                      style: localeFont(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: cs.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sizeText,
                      style: localeFont(
                        fontSize: 12,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: KuberSpace.xl),

        AppButton(
          label: context.l10n.openFile,
          icon: Icons.open_in_new_rounded,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: _openFile,
        ),
        const SizedBox(height: KuberSpace.md),
        AppButton(
          label: _isSaving
              ? context.l10n.savingEllipsis
              : context.l10n.saveToFolder,
          icon: Icons.save_alt_rounded,
          type: AppButtonType.normal,
          fullWidth: true,
          onPressed: _isSaving ? null : _saveToFolder,
        ),
        const SizedBox(height: KuberSpace.md),
        AppButton(
          label: context.l10n.shareLabel,
          icon: Icons.share_outlined,
          type: AppButtonType.normal,
          fullWidth: true,
          onPressed: _share,
        ),
      ],
    );
  }

  // ---- Error -----------------------------------------------------------------

  Widget _buildError(ColorScheme cs) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: cs.error.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.error_outline_rounded, size: 36, color: cs.error),
        ),
        const SizedBox(height: KuberSpace.lg),
        Text(
          context.l10n.exportFailed,
          style: localeFont(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: KuberSpace.sm),
        Text(
          _errorMessage,
          style: localeFont(fontSize: 14, color: cs.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: KuberSpace.xl),
        AppButton(
          label: context.l10n.tryAgain,
          type: AppButtonType.primary,
          fullWidth: true,
          onPressed: () => setState(() => _stage = _Stage.options),
        ),
        const SizedBox(height: KuberSpace.md),
        AppButton(
          label: context.l10n.cancelLabel,
          type: AppButtonType.normal,
          fullWidth: true,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  // ---- Logic -----------------------------------------------------------------

  Future<void> _startExport() async {
    setState(() => _stage = _Stage.progress);
    try {
      final service = ref.read(dataServiceProvider);
      final timestamp = DateFormat('yyyy_MM_dd_HHmm').format(DateTime.now());

      Uint8List bytes;
      String fileName;

      if (_format == _ExportFmt.csv) {
        final exports = await service.exportData();
        final csvString = exports.values.first;
        const bom = [0xEF, 0xBB, 0xBF];
        bytes = Uint8List.fromList([...bom, ...utf8.encode(csvString)]);
        fileName = 'kuber_export_$timestamp.csv';
      } else {
        final jsonString = await service.exportJson();
        bytes = Uint8List.fromList(utf8.encode(jsonString));
        fileName = 'kuber_backup_$timestamp.json';
      }

      final cacheDir = await getTemporaryDirectory();
      final tempFile = File('${cacheDir.path}/$fileName');
      await tempFile.writeAsBytes(bytes, flush: true);

      if (!mounted) return;
      setState(() {
        _bytes = bytes;
        _tempFile = tempFile;
        _stage = _Stage.complete;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = context.l10n.exportGenerateFailed;
        _stage = _Stage.error;
      });
    }
  }

  Future<void> _openFile() async {
    final file = _tempFile;
    if (file == null) return;
    final fileName = file.path.split('/').last;
    final mimeType = fileName.toLowerCase().endsWith('.json')
        ? 'application/json'
        : 'text/csv';
    final result = await OpenFilex.open(file.path, type: mimeType);
    if (result.type != ResultType.done && mounted) {
      showKuberSnackBar(context, context.l10n.noAppToOpen);
    }
  }

  Future<void> _saveToFolder() async {
    final bytes = _bytes;
    final file = _tempFile;
    if (bytes == null || file == null) return;
    setState(() => _isSaving = true);
    try {
      final fileName = file.path.split('/').last;
      final isJson = fileName.toLowerCase().endsWith('.json');
      final result = await saveUserFile(
        context,
        bytes: bytes,
        fileName: fileName,
        extensions: [isJson ? 'json' : 'csv'],
        dialogTitle: context.l10n.saveACopy,
      );
      if (mounted && result == SaveFileResult.saved) {
        showKuberSnackBar(context, context.l10n.fileSaved);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _share() async {
    final bytes = _bytes;
    final file = _tempFile;
    if (bytes == null || file == null) return;
    final fileName = file.path.split('/').last;
    final isJson = fileName.toLowerCase().endsWith('.json');
    final mimeType = isJson ? 'application/json' : 'text/csv';
    try {
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, name: fileName, mimeType: mimeType)],
        ),
      );
    } catch (e) {
      debugPrint('Share failed: $e');
      if (mounted) {
        showKuberSnackBar(context, context.l10n.saveFileShareFailed, isError: true);
      }
    }
  }
}

/// Success mark: circle 0.6 to 1 on springFast, then the check draws over
/// 250 ms after an 80 ms delay (motion.md "Empty states, errors, success").
/// Subtle fades, Off shows it drawn. Fires the confirm haptic once.
class _SuccessCheck extends StatefulWidget {
  const _SuccessCheck({required this.color});
  final Color color;

  @override
  State<_SuccessCheck> createState() => _SuccessCheckState();
}

class _SuccessCheckState extends State<_SuccessCheck>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 330));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    KuberHaptics.confirm();
    final level = KuberMotion.levelOf(context);
    if (level == MotionLevel.off) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final level = KuberMotion.levelOf(context);
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          final expressive = level == MotionLevel.expressive;
          final circleT = (t * 330 / KuberMotion.fastCurve.settle.inMilliseconds)
              .clamp(0.0, 1.0);
          final scale = expressive
              ? 0.6 + 0.4 * KuberMotion.fastCurve.transform(circleT)
              : 1.0;
          final fade = expressive ? 1.0 : Curves.easeOut.transform(t);
          final draw = level == MotionLevel.expressive
              ? KuberMotion.curveEffects
                  .transform(((t * 330 - 80) / 250).clamp(0.0, 1.0))
              : 1.0;
          return Opacity(
            opacity: fade,
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: CustomPaint(
                  painter: _CheckPainter(widget.color, draw),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  _CheckPainter(this.color, this.progress);
  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final path = Path()
      ..moveTo(w * 0.31, w * 0.52)
      ..lineTo(w * 0.45, w * 0.66)
      ..lineTo(w * 0.70, w * 0.38);
    final m = path.computeMetrics().first;
    canvas.drawPath(
      m.extractPath(0, m.length * progress),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_CheckPainter o) => o.progress != progress || o.color != color;
}
