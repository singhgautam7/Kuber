import '../../core/motion/motion.dart';
import 'dart:math' show max, min;

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/utils/locale_font.dart';

/// A bordered card of key/value rows that replaces the old card-in-card field
/// grid in the view bottom sheets. The card has a rounded [cs.outlineVariant] border;
/// rows inside are separated by a 1px divider.
///
/// Row variants (see the `InfoTableRow` subclasses):
///  * [InfoTableDataRow] — standard `label → value`. Set [InfoTableDataRow.valueColor]
///    for a highlighted (colored) value, [InfoTableDataRow.valueLeadingIcon] for
///    a leading icon before the value, or [InfoTableDataRow.tappable] for a
///    drill-down row (trailing chevron + press state).
///  * [InfoTableHighlightRow] — convenience for a colored status/amount value.
///  * [InfoTableLabelOnlyRow] — label spans full width with the value on the
///    line below (standalone facts).
class InfoTable extends StatelessWidget {
  final List<InfoTableRow> rows;

  const InfoTable({required this.rows, super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dividerColor = cs.outlineVariant;

    final children = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      children.add(_RowWidget(row: rows[i]));
      if (i != rows.length - 1) {
        children.add(Divider(height: 1, thickness: 1, color: dividerColor));
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: KuberShape.cardR,
      ),
      // Border on top of the rows, so header / highlight fills never cover
      // it at the corners.
      foregroundDecoration: BoxDecoration(
        borderRadius: KuberShape.cardR,
        border: Border.all(color: cs.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

// ── Row models ────────────────────────────────────────────────────────────────

sealed class InfoTableRow {
  const InfoTableRow();
}

/// Standard, highlighted, icon-value, or tappable row depending on the fields
/// supplied.
class InfoTableDataRow extends InfoTableRow {
  final String label;
  final String value;

  /// Colors the value text (highlighted variant). Also colors the chevron when
  /// [tappable].
  final Color? valueColor;

  /// When set, renders a small leading icon before the value.
  final IconData? valueLeadingIcon;

  /// Color for [valueLeadingIcon]. Defaults to the muted label color.
  final Color? valueIconColor;

  /// A small 16 dp icon after the value in onSurfaceVariant (the lock on a
  /// linked transaction's locked fields).
  final IconData? valueTrailingIcon;

  /// Renders a trailing chevron and a press state.
  final bool tappable;
  final VoidCallback? onTap;

  /// Optional long-press handler (e.g. copy-to-clipboard). Works on both the
  /// standard and tappable variants; adds a press state to standard rows.
  final VoidCallback? onLongPress;

  const InfoTableDataRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.valueLeadingIcon,
    this.valueIconColor,
    this.valueTrailingIcon,
    this.tappable = false,
    this.onTap,
    this.onLongPress,
  });
}

/// Convenience for a colored status/amount value (`Active` green, `Exceeded`
/// red, …).
class InfoTableHighlightRow extends InfoTableRow {
  final String label;
  final String value;
  final Color valueColor;

  const InfoTableHighlightRow({
    required this.label,
    required this.value,
    required this.valueColor,
  });
}

/// Full-width row: optional label on top, value on the line below. Used for
/// standalone facts where the value would not fit on the right.
class InfoTableLabelOnlyRow extends InfoTableRow {
  final String? label;
  final String value;

  const InfoTableLabelOnlyRow({required this.value, this.label});
}

// ── Rendering ─────────────────────────────────────────────────────────────────

const double _hPad = 16;
const double _minRowHeight = 52;

class _RowWidget extends StatelessWidget {
  final InfoTableRow row;

  const _RowWidget({required this.row});

  static TextStyle _labelStyle(ColorScheme cs) => localeFont(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: cs.onSurfaceVariant,
        height: 20 / 14,
      );

  static TextStyle _valueStyle(ColorScheme cs, [Color? color]) => localeFont(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: color ?? cs.onSurface,
        height: 20 / 14,
        fontFeatures: const [FontFeature.tabularFigures()],
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final r = row;
    return switch (r) {
      InfoTableDataRow() when r.tappable => _tappable(cs, r),
      InfoTableDataRow() when r.onLongPress != null => _longPressable(cs, r),
      InfoTableDataRow() => _standard(cs, r),
      InfoTableHighlightRow() => _standard(
          cs,
          InfoTableDataRow(
            label: r.label,
            value: r.value,
            valueColor: r.valueColor,
          ),
        ),
      InfoTableLabelOnlyRow() => _labelOnly(cs, r),
    };
  }

  /// Large font sizes: a label that fits in half the row keeps its width
  /// (the value wraps, as before); a longer one wraps between words, never
  /// inside one, leaving the value up to half the row so an amount stays on
  /// one line. [trailing] is space after the value (chevron).
  Widget _label(BuildContext context, ColorScheme cs, InfoTableDataRow r,
      double rowWidth, {double trailing = 0}) {
    final dir = Directionality.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    double width(String text, TextStyle style) {
      final p = TextPainter(
          text: TextSpan(text: text, style: style), textDirection: dir, textScaler: scaler, maxLines: 1)
        ..layout();
      final w = p.width;
      p.dispose();
      return w;
    }

    final labelStyle = _labelStyle(cs);
    final half = rowWidth * 0.5;
    var maxWidth = width(r.label, labelStyle).ceilToDouble();
    if (maxWidth > half) {
      final longestWord =
          r.label.split(' ').map((w) => width(w, labelStyle)).fold(0.0, max);
      final value = width(r.value, _valueStyle(cs)) + (r.valueLeadingIcon != null ? 26 : 0) +
          (r.valueTrailingIcon != null ? 22 : 0);
      maxWidth = max(longestWord, rowWidth - 16 - trailing - min(value, half));
    }
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Text(r.label, style: labelStyle),
    );
  }

  Widget _standard(ColorScheme cs, InfoTableDataRow r) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _minRowHeight),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _hPad, vertical: 8),
        child: LayoutBuilder(
          builder: (context, c) => Row(
            children: [
              _label(context, cs, r, c.maxWidth),
              const SizedBox(width: 16),
              Expanded(child: _valueContent(cs, r, alignEnd: true)),
            ],
          ),
        ),
      ),
    );
  }

  /// A standard row that also copies on long-press (with a brief press tint).
  Widget _longPressable(ColorScheme cs, InfoTableDataRow r) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: r.onTap,
        onLongPress: r.onLongPress == null
            ? null
            : () {
                KuberHaptics.longPress();
                r.onLongPress!();
              },
        child: _standard(cs, r),
      ),
    );
  }

  Widget _tappable(ColorScheme cs, InfoTableDataRow r) {
    final accent = r.valueColor ?? cs.primary;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: r.onTap,
        onLongPress: r.onLongPress == null
            ? null
            : () {
                KuberHaptics.longPress();
                r.onLongPress!();
              },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: _minRowHeight),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: _hPad, vertical: 8),
            child: LayoutBuilder(
              builder: (context, c) => Row(
                children: [
                  if (r.label.isNotEmpty) ...[
                    _label(context, cs, r, c.maxWidth, trailing: 26),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    child: _valueContent(
                      cs,
                      r,
                      alignEnd: r.label.isNotEmpty,
                      forceColor: accent,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.chevron_right_rounded, size: 18, color: accent),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _labelOnly(ColorScheme cs, InfoTableLabelOnlyRow r) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _hPad, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (r.label != null) ...[
            Text(r.label!, style: _labelStyle(cs)),
            const SizedBox(height: 4),
          ],
          Text(r.value, style: _valueStyle(cs)),
        ],
      ),
    );
  }

  /// The right-hand value: optional plain leading icon + text.
  Widget _valueContent(
    ColorScheme cs,
    InfoTableDataRow r, {
    required bool alignEnd,
    Color? forceColor,
  }) {
    return Row(
      mainAxisAlignment:
          alignEnd ? MainAxisAlignment.end : MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (r.valueLeadingIcon != null) ...[
          Icon(
            r.valueLeadingIcon,
            size: 18,
            color: r.valueIconColor ?? cs.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            r.value,
            textAlign: alignEnd ? TextAlign.end : TextAlign.start,
            style: _valueStyle(cs, forceColor ?? r.valueColor),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
        if (r.valueTrailingIcon != null) ...[
          const SizedBox(width: 6),
          Icon(r.valueTrailingIcon, size: 16, color: cs.onSurfaceVariant),
        ],
      ],
    );
  }
}

/// Shared amount hero: caption → large colored amount → optional sub-line.
/// Used at the top of the transaction and account view sheets (above the
/// [InfoTable]).
class SheetAmountHero extends StatelessWidget {
  final String caption;
  final String amount;
  final Color amountColor;

  /// Optional muted line below the amount (e.g. "Last transaction 1 hour ago").
  final String? subline;
  final IconData? sublineIcon;

  const SheetAmountHero({
    required this.caption,
    required this.amount,
    required this.amountColor,
    this.subline,
    this.sublineIcon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          caption.toUpperCase(),
          style: theme.textTheme.labelMedium!
              .copyWith(letterSpacing: 0.8, color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: KuberSpace.xs),
        Text(
          amount,
          style: theme.textTheme.headlineMedium!.copyWith(color: amountColor),
        ),
        if (subline != null) ...[
          const SizedBox(height: KuberSpace.sm),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (sublineIcon != null) ...[
                Icon(sublineIcon, size: 16, color: cs.onSurfaceVariant),
                const SizedBox(width: KuberSpace.sm),
              ],
              Flexible(
                child: Text(
                  subline!,
                  style: theme.textTheme.bodyMedium!
                      .copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
