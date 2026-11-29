import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/services/widget_sync_plan.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../settings/providers/settings_provider.dart';
import '../../widgets_gallery/data/widget_catalog.dart';

/// The colour roles a widget draws with in one colour mode, for the preview and
/// the swatches (native `WidgetScheme` is the real thing). App accent follows
/// the active Kuber family in the current brightness (as the `theme_scheme`
/// blob does); Wallpaper colours use the app's colour scheme (the system
/// palette is not readable from here); Light and Dark use the family's tokens
/// in that brightness.
class WidgetPreviewScheme {
  const WidgetPreviewScheme({
    required this.surface,
    required this.container,
    required this.onSurface,
    required this.onVariant,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.outline,
    required this.income,
    required this.expense,
    required this.warning,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
  });

  final Color surface, container, onSurface, onVariant, primary, onPrimary;
  final Color primaryContainer, onPrimaryContainer, outline, income, expense, warning;

  /// Tonal buttons and tiles (quick actions, Quick add, small action pills).
  final Color secondaryContainer, onSecondaryContainer;

  factory WidgetPreviewScheme.tokens(ThemeVariant variant, Brightness b) {
    final t = KuberTokens.of(variant, b);
    final cs = AppTheme.schemeOf(variant, b);
    final base = t.surfaceCard;
    Color over(Color c) => Color.alphaBlend(c, base);
    return WidgetPreviewScheme(
      surface: base,
      container: over(t.surfaceMuted),
      onSurface: over(t.textPrimary),
      onVariant: over(t.textSecondary),
      primary: t.primary,
      onPrimary: t.onPrimary,
      primaryContainer: over(t.primarySubtle),
      onPrimaryContainer: t.primaryText,
      outline: over(t.border),
      income: t.income,
      expense: t.expense,
      warning: t.warning,
      secondaryContainer: over(cs.secondaryContainer),
      onSecondaryContainer: cs.onSecondaryContainer,
    );
  }

  static WidgetPreviewScheme of(BuildContext context, WidgetColorMode mode) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    if (mode == WidgetColorMode.wallpaper) {
      final money = context.kuberMoney;
      return WidgetPreviewScheme(
        surface: cs.surfaceContainerLow,
        container: cs.surfaceContainerHighest,
        onSurface: cs.onSurface,
        onVariant: cs.onSurfaceVariant,
        primary: cs.primary,
        onPrimary: cs.onPrimary,
        primaryContainer: cs.primaryContainer,
        onPrimaryContainer: cs.onPrimaryContainer,
        outline: cs.outlineVariant,
        income: money.income,
        expense: money.expense,
        warning: money.warning,
        secondaryContainer: cs.secondaryContainer,
        onSecondaryContainer: cs.onSecondaryContainer,
      );
    }
    final variant = ProviderScope.containerOf(context).read(themeVariantProvider);
    final b = switch (mode) {
      WidgetColorMode.light => Brightness.light,
      WidgetColorMode.dark => Brightness.dark,
      _ => theme.brightness,
    };
    return WidgetPreviewScheme.tokens(variant, b);
  }

  Color tone(Color fg, [double a = 0.2]) => Color.alphaBlend(fg.withValues(alpha: a), surface);
}

/// Design grid assumption (handoff): 4 columns on 360 dp, cell about 82 x 94 dp.
Size widgetBoxSize((int, int) cells) => Size(cells.$1 * 82.0 - 8, cells.$2 * 94.0 - 8);

/// Live preview at the top of the widget settings: the widget on a sample
/// wallpaper at its default size, with the current colours, background opacity
/// and Hide amounts.
class WidgetSettingsPreview extends StatelessWidget {
  const WidgetSettingsPreview({super.key, required this.kind, required this.options});

  final String kind;
  final WidgetOptions options;

  @override
  Widget build(BuildContext context) {
    final spec = specById(kind);
    if (spec == null) return const SizedBox.shrink();
    return WidgetWallpaper(
      child: WidgetPreview(kind: spec.kind, size: spec.defaultSize, options: options),
    );
  }
}

/// The sample wallpaper widgets sit on in the settings preview and the gallery.
class WidgetWallpaper extends StatelessWidget {
  const WidgetWallpaper({super.key, required this.child, this.padding = KuberSpace.lg});

  final Widget child;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(padding),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(KuberShape.extraLarge - 4),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.tertiaryContainer, cs.primaryContainer],
        ),
      ),
      child: child,
    );
  }
}

/// The one preview scaffold for every widget kind: shell (background with
/// opacity, padding 16 / 12 / 8), header, then a body per kind and size that
/// follows the board generator (`v71_e.js`). Sample data only; amounts use the
/// user's currency and number format; Hide amounts masks every amount. The
/// largest font drops secondary lines and rows as the native widget does.
class WidgetPreview extends ConsumerWidget {
  const WidgetPreview({
    super.key,
    required this.kind,
    required this.size,
    this.options = const WidgetOptions(),
  });

  final WidgetKind kind;
  final (int, int) size;
  final WidgetOptions options;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final box = widgetBoxSize(size);
    final c = _Ctx(context, ref.watch(formatterProvider), options, kind, size, box);
    final pill = kind == WidgetKind.ask;
    final bg = pill
        ? c.p.container
        : kind == WidgetKind.voice
            ? c.p.primaryContainer
            : c.p.surface;
    final fade = bg.withValues(alpha: options.opacity / 100);
    final pad = size.$2 == 1 ? (size.$1 == 1 ? 8.0 : 12.0) : 16.0;
    final h = pill ? math.min(box.height, 64.0) : box.height;
    final shell = Container(
      width: box.width,
      height: h,
      padding: EdgeInsets.all(pad),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: fade,
        borderRadius: BorderRadius.circular(pill ? KuberShape.full : KuberShape.extraLarge - 4),
      ),
      child: c.body(h - 2 * pad),
    );
    return FittedBox(fit: BoxFit.scaleDown, child: shell);
  }
}

// ------------------------------------------------------------------------------------

const _quickIcons = {
  'add': Icons.add,
  'voice': Icons.mic,
  'recurring': Icons.autorenew,
  'loan': Icons.account_balance_outlined,
  'invest': Icons.show_chart,
  'lend': Icons.handshake_outlined,
  'ask': Icons.auto_awesome,
  'calc': Icons.calculate_outlined,
  'notes': Icons.sticky_note_2_outlined,
  'sms': Icons.sms_outlined,
};

const _heat = [0, 1, 3, 0, 2, 4, 1, 0, 2, 2, 1, 3, 0, 1, 4, 2, 0, 1, 2, 3, 1, 0, 2, 1, 4, 3, 1, 2, 0, 1];
const _heatAlpha = [0.22, 0.42, 0.66, 0.9];

class _Ctx {
  _Ctx(this.context, this.fmt, this.o, this.kind, this.size, this.box)
      : p = WidgetPreviewScheme.of(context, o.mode),
        tt = Theme.of(context).textTheme,
        l = context.l10n,
        fs = MediaQuery.textScalerOf(context).scale(10) / 10,
        pad = size.$2 == 1 ? (size.$1 == 1 ? 8.0 : 12.0) : 16.0;

  final BuildContext context;
  final AppFormatter fmt;
  final WidgetOptions o;
  final WidgetKind kind;
  final (int, int) size;
  final Size box;
  final WidgetPreviewScheme p;
  final TextTheme tt;
  final AppLocalizations l;
  final double fs, pad;

  int get cols => size.$1;
  int get rows => size.$2;
  bool get big => fs > 1.3;
  bool get hide => o.hide;
  double get headerH => math.max(24.0, 12 * 1.3 * fs + 4);

  String amt(num v) => hide ? '${fmt.symbol} ••••' : fmt.formatCurrency(v);
  String get month => DateFormat('MMMM', Localizations.localeOf(context).toLanguageTag()).format(DateTime.now());
  String get monthShort => DateFormat('MMM', Localizations.localeOf(context).toLanguageTag()).format(DateTime.now());

  TextStyle st(TextStyle? s, Color c) => (s ?? const TextStyle()).copyWith(color: c);
  Widget txt(String s, TextStyle style, {int lines = 1}) =>
      Text(s, maxLines: lines, overflow: TextOverflow.ellipsis, style: style);
  Widget small(String s, [Color? color]) => txt(s, st(tt.bodySmall, color ?? p.onVariant));
  Widget value(String s, TextStyle? style, [Color? color]) => txt(s, st(style, color ?? p.onSurface));

  Widget header(IconData icon, String title, {Widget? slot, bool compact = false}) => SizedBox(
        height: compact ? 16 : headerH,
        child: Row(children: [
          Icon(icon, size: 16, color: p.primary),
          const SizedBox(width: 6),
          Expanded(child: txt(title, st(tt.labelMedium, p.onVariant))),
          ?slot,
        ]),
      );

  Widget tile(IconData i, Color fg, {double s = 32, Color? bg, bool circle = false, double? radius}) => Container(
        width: s,
        height: s,
        decoration: BoxDecoration(
          color: bg ?? p.tone(fg),
          borderRadius: BorderRadius.circular(circle ? KuberShape.full : (radius ?? KuberShape.small)),
        ),
        child: Icon(i, size: s >= 48 ? 24 : s >= 40 ? 22 : 18, color: fg),
      );

  Widget pill(IconData? i, String? label, {bool filled = false}) {
    final bg = filled ? p.primary : p.secondaryContainer;
    final fg = filled ? p.onPrimary : p.onSecondaryContainer;
    return Container(
      height: 32,
      padding: EdgeInsets.symmetric(horizontal: label == null ? 8 : 12),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(KuberShape.full)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (i != null) Icon(i, size: 18, color: fg),
        if (i != null && label != null) const SizedBox(width: 4),
        if (label != null) Text(label, style: st(tt.labelMedium, fg)),
      ]),
    );
  }

  Widget legend(Color dot, String label, String? val, {Color? valColor}) => Row(children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Expanded(child: txt(label, st(tt.bodySmall, p.onVariant))),
        if (val != null) txt(val, st(tt.titleSmall, valColor ?? p.onSurface)),
      ]);

  Widget bar(double frac, Color c, {double h = 6}) => ClipRRect(
        borderRadius: BorderRadius.circular(h / 2),
        child: LinearProgressIndicator(value: frac.clamp(0, 1), minHeight: h, color: c, backgroundColor: p.container),
      );

  /// Rows that fit [reserved]-less space, [rowH] each, at least 1 (native `Ui.fit`).
  int fit(int max, double contentH, double rowH, {double reserved = 0}) {
    final avail = contentH - headerH - 6 - reserved;
    final per = math.max(rowH, rowH * math.min(fs, 1.6));
    return ((avail + 2) / per).floor().clamp(1, math.max(1, max));
  }

  Widget row(IconData i, Color fg, String title, String? sub, String? amount,
      {Color? amountColor, bool dot = false}) {
    final rowH = big ? 56.0 : 44.0;
    return SizedBox(
      height: rowH,
      child: Row(children: [
        tile(i, fg),
        const SizedBox(width: 12),
        Expanded(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            txt(title, st(tt.titleSmall, p.onSurface)),
            if (sub != null) small(sub),
          ]),
        ),
        if (amount != null) ...[
          const SizedBox(width: 8),
          txt(amount, st(tt.titleSmall, amountColor ?? p.onSurface)),
        ],
      ]),
    );
  }

  // ---- bodies -------------------------------------------------------------------

  Widget body(double contentH) => switch (kind) {
        WidgetKind.net => _net(),
        WidgetKind.account => _account(),
        WidgetKind.sms => _sms(),
        WidgetKind.events => _eventsList(contentH),
        WidgetKind.recent => _recent(contentH),
        WidgetKind.quick => _quick(contentH),
        WidgetKind.trends => _trends(contentH),
        WidgetKind.donut => _donut(contentH),
        WidgetKind.budget => _budget(),
        WidgetKind.notes => _notes(),
        WidgetKind.ask => _ask(),
        WidgetKind.voice => Center(child: tile(Icons.mic, p.onPrimary, s: 48, bg: p.primary, circle: true)),
        WidgetKind.quickAdd => Center(child: tile(Icons.add, p.onSecondaryContainer, s: 48, bg: p.secondaryContainer, radius: 16)),
        WidgetKind.today => _today(),
        WidgetKind.ledger => _ledger(),
        WidgetKind.calendar => _calendar(contentH),
      };

  Widget oneRow(Widget? head, List<Widget> lines) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [if (head != null && !big) head, ...lines],
      );

  Widget _net() {
    final week = o.period == 'week';
    final short = (rows == 1 && cols == 2) || (big && cols == 2);
    final title = week ? l.wdgNetWeek : l.wdgNetTitle(short ? monthShort : month);
    const net = 18240, inc = 82400, exp = 64160;
    final sp = rows == 1 ? (big ? tt.titleMedium : tt.titleLarge) : cols == 2 ? (big ? tt.titleMedium : tt.headlineSmall) : (big ? tt.titleLarge : tt.headlineMedium);
    final v = value(hide ? amt(net) : '+${fmt.formatCurrency(net)}', sp, hide ? p.onSurface : p.income);
    final head = header(Icons.account_balance_wallet_outlined, title);
    if (rows == 1) return oneRow(head, [v]);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      head,
      const Spacer(),
      v,
      const SizedBox(height: 8),
      if (cols == 4 && !big) ...[
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: SizedBox(
            height: 6,
            child: Row(children: [
              Expanded(flex: 56, child: ColoredBox(color: p.income)),
              Expanded(flex: 44, child: ColoredBox(color: p.expense)),
            ]),
          ),
        ),
        const SizedBox(height: 8),
      ],
      if (!(big && cols == 2)) ...[
        legend(p.income, l.wdgIncome, amt(inc)),
        legend(p.expense, l.wdgExpense, amt(exp)),
      ],
    ]);
  }

  Widget _account() {
    final head = header(Icons.account_balance_outlined, 'HDFC Savings');
    final v = value(amt(124560), rows == 1 ? tt.titleLarge : tt.headlineSmall);
    if (rows == 1) return oneRow(head, [v]);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [tile(Icons.account_balance_outlined, p.primary), const Spacer(), if (!big) small('••4321')]),
      const Spacer(),
      small('HDFC Savings', p.onVariant),
      v,
      if (!big) small(l.accountTypeBank),
    ]);
  }

  Widget _sms() {
    if (cols == 1) {
      return Center(
        child: Stack(clipBehavior: Clip.none, children: [
          Icon(Icons.sms_outlined, size: 28, color: p.primary),
          Positioned(
            right: -14,
            top: -8,
            child: Container(
              constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(color: p.expense, borderRadius: BorderRadius.circular(KuberShape.full)),
              child: Text('7', style: st(tt.labelMedium, p.onPrimary)),
            ),
          ),
        ]),
      );
    }
    return Row(children: [
      tile(Icons.sms_outlined, p.onPrimaryContainer, s: 40, bg: p.primaryContainer),
      const SizedBox(width: 12),
      Expanded(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          value(big ? '7' : l.wdgSmsToReview('7'), big ? tt.titleLarge : tt.titleSmall),
          if (!big) small(l.wdgSmsBank),
        ]),
      ),
    ]);
  }

  static const _events = [
    (Icons.account_balance_outlined, 'Home loan EMI', 'Fri 5 Dec', 21696),
    (Icons.show_chart, 'Nifty 50 SIP', 'Fri 5 Dec', 5500),
    (Icons.handshake_outlined, 'Rahul pays back', 'Mon 8 Dec', 2500),
    (Icons.autorenew, 'Netflix', 'Fri 12 Dec', 649),
  ];
  Color _eventColor(int i) => [p.primary, p.income, p.warning, p.onPrimaryContainer][i % 4];

  Widget _eventsList(double contentH) {
    final head = header(Icons.event_outlined, big && cols == 2 ? l.wdgEventsShort : l.wdgEventsTitle,
        slot: cols == 4 && !big ? Text(l.wdgViewAll, style: st(tt.labelMedium, p.primary)) : null);
    if (cols == 2) {
      final e = _events.first;
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        head,
        const Spacer(),
        tile(e.$1, _eventColor(0)),
        const SizedBox(height: 4),
        value(e.$2, tt.titleSmall),
        small(e.$3 + (big ? '' : ' · ${amt(e.$4)}')),
        if (!big) Text(l.wdgMore('3'), style: st(tt.labelMedium, p.primary)),
      ]);
    }
    final n = fit(_events.length, contentH, big ? 56 : 44, reserved: 8);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      head,
      const SizedBox(height: 8),
      for (var i = 0; i < n; i++) row(_events[i].$1, _eventColor(i), _events[i].$2, big ? null : _events[i].$3, amt(_events[i].$4)),
    ]);
  }

  Widget _recent(double contentH) {
    const list = [
      (Icons.restaurant, 'Tea with Ravi', 'Cash · Today', '−', 80, false),
      (Icons.local_grocery_store_outlined, 'Groceries', 'Cash · Today', '−', 627, false),
      (Icons.work_outline, 'Salary', 'HDFC Bank · Yesterday', '+', 65000, true),
      (Icons.local_gas_station_outlined, 'Petrol', 'HDFC Millennia · 26 Nov', '−', 1500, false),
      (Icons.movie_outlined, 'PVR', 'HDFC Millennia · 25 Nov', '−', 840, false),
    ];
    final colors = [p.expense, p.income, p.income, p.onVariant, p.warning];
    final n = fit(list.length, contentH, big ? 56 : 44, reserved: 8);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      header(Icons.receipt_long_outlined, l.wdgRecentTitle,
          slot: big ? null : Text(l.wdgViewAll, style: st(tt.labelMedium, p.primary))),
      const SizedBox(height: 8),
      for (var i = 0; i < n; i++)
        row(list[i].$1, colors[i], list[i].$2, big ? null : list[i].$3, '${list[i].$4}${amt(list[i].$5).replaceFirst('-', '')}',
            amountColor: hide ? p.onSurface : (list[i].$6 ? p.income : p.onSurface)),
    ]);
  }

  Widget _quick(double contentH) {
    final ids = o.buttons.where(_quickIcons.containsKey).take(8).toList();
    final shown = cols == 4 && rows >= 2 ? ids : ids.take(4).toList();
    final perRow = cols == 2 ? 2 : 4;
    final rowsN = (shown.length / perRow).ceil();
    final circle = rows == 1 ? 40.0 : 44.0;
    final labels = !big && contentH >= rowsN * (circle + 19) + (rowsN - 1) * 8;
    final names = {
      'add': l.wdgQaAdd, 'voice': l.wdgQaVoice, 'recurring': l.wdgQaRecurring, 'loan': l.wdgQaLoan,
      'invest': l.wdgQaInvest, 'lend': l.wdgQaLend, 'ask': l.wdgQaAsk, 'calc': l.wdgQaCalc,
      'notes': l.wdgQaNotes, 'sms': l.wdgQaSms,
    };
    Widget button(String id) => Expanded(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            tile(_quickIcons[id]!, id == 'voice' ? p.onPrimary : p.onSecondaryContainer, s: circle,
                bg: id == 'voice' ? p.primary : p.secondaryContainer, circle: true),
            if (labels) ...[const SizedBox(height: 4), txt(names[id] ?? id, st(tt.labelSmall, p.onSurface))],
          ]),
        );
    return Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      for (var r = 0; r < rowsN; r++) ...[
        if (r > 0) const SizedBox(height: 8),
        Row(children: [
          for (var i = 0; i < perRow; i++)
            if (r * perRow + i < shown.length) button(shown[r * perRow + i]) else const Expanded(child: SizedBox()),
        ]),
      ],
    ]);
  }

  Widget _trends(double contentH) {
    final range = o.range;
    final sub = range == '4W' ? l.wdgLast4w : range == '6M' ? l.wdgLast6m : l.wdgLast7;
    final amount = range == '4W' ? 31250 : range == '6M' ? 184300 : 8510;
    final sel = const ['7D', '4W', '6M'].indexOf(range);
    final heights = range == '6M'
        ? const [0.62, 0.48, 0.8, 0.55, 0.7, 0.9]
        : range == '4W'
            ? const [0.7, 0.5, 0.85, 0.6]
            : const [0.4, 0.7, 0.3, 0.9, 0.5, 0.8, 0.6];
    Widget chips() => Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(color: p.container, borderRadius: BorderRadius.circular(KuberShape.full)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            for (final (i, t) in const ['7D', '4W', '6M'].indexed)
              Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: i == sel ? p.primary : Colors.transparent, borderRadius: BorderRadius.circular(KuberShape.full)),
                child: Text(t, style: st(tt.labelMedium, i == sel ? p.onPrimary : p.onVariant)),
              ),
          ]),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      header(Icons.trending_up, cols == 2 ? l.wdgTrendShort : l.wdgTrendTitle, slot: cols == 4 && !big ? chips() : null),
      const SizedBox(height: 8),
      value(amt(amount), big ? tt.titleMedium : cols == 2 ? tt.titleLarge : tt.headlineSmall),
      if (cols == 4 && !big) small(sub),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (final (i, h) in heights.indexed) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: FractionallySizedBox(
                heightFactor: h,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: i == heights.length - 1 ? p.primary : Color.alphaBlend(p.primary.withValues(alpha: .32), p.surface),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  ),
                ),
              ),
            ),
          ],
        ]),
        ),
      ),
    ]);
  }

  Widget _donut(double contentH) {
    final dia = math.min(cols == 2 ? (big ? 96.0 : 112.0) : 124.0, contentH - headerH - 14).clamp(48.0, 140.0);
    final cats = [(p.primary, 'Food', 34), (p.income, 'Travel', 28), (p.expense, 'Bills', 16), (p.warning, l.wdgOther, 22)];
    final ring = SizedBox(
      width: dia,
      height: dia,
      child: CustomPaint(
        painter: _RingPainter([for (final c in cats) c.$3 / 100], [for (final c in cats) c.$1], p.container, 14 * dia / 124),
        child: Center(
          child: cols == 2 && big ? null : value(hide ? amt(0) : fmt.formatCompactCurrency(64160), big ? tt.labelSmall : tt.titleSmall),
        ),
      ),
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      header(Icons.donut_large, l.wdgDonutTitle(month)),
      const SizedBox(height: 8),
      Expanded(
        child: Row(children: [
          ring,
          if (cols == 4) ...[
            const SizedBox(width: 16),
            Expanded(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (final c in cats.take(big ? 2 : 4)) legend(c.$1, c.$2, '${c.$3} %'),
              ]),
            ),
          ],
        ]),
      ),
    ]);
  }

  Widget _budget() {
    const list = [('Groceries', .86, 6920, 8000), ('Dining', 1.08, 4320, 4000), ('Fuel', .42, 2100, 5000), ('Shopping', .3, 1500, 5000)];
    Color color(double f) => f >= 1 ? p.expense : f >= .9 ? p.warning : p.primary;
    final head = header(Icons.pie_chart_outline, l.wdgBudgetTitle(month));
    if (cols == 2) {
      final b = list[1];
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        head,
        const Spacer(),
        Row(children: [
          SizedBox(
            width: big ? 56 : 72,
            height: big ? 56 : 72,
            child: CustomPaint(
              painter: _RingPainter([b.$2.clamp(0, 1).toDouble()], [color(b.$2)], p.container, 6),
              child: Center(child: Text('${(b.$2 * 100).round()}%', style: st(tt.labelMedium, p.expense))),
            ),
          ),
        ]),
        const SizedBox(height: 4),
        value(b.$1, tt.titleSmall),
        if (!big) Text(l.wdgMore('3'), style: st(tt.labelMedium, p.primary)),
      ]);
    }
    final n = (rows == 2 ? 2 : 3) - (big ? 1 : 0);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      head,
      const SizedBox(height: 8),
      for (final b in list.take(math.max(1, n))) ...[
        Row(children: [
          Expanded(child: txt(b.$1, st(tt.titleSmall, p.onSurface))),
          txt(hide ? '${(b.$2 * 100).round()} %' : '${fmt.formatCurrency(b.$3)} / ${fmt.formatCurrency(b.$4)}',
              st(tt.bodySmall, b.$2 >= 1 ? p.expense : p.onVariant)),
        ]),
        const SizedBox(height: 4),
        bar(b.$2.toDouble(), color(b.$2)),
        const SizedBox(height: 10),
      ],
    ]);
  }

  Widget _notes() {
    const notes = [
      ('Weekly list', 'Milk, eggs, atta, dal, 1240 groceries cash'),
      ('Goa trip split', 'Flights 18,400 · stay 12,000 · split 4'),
      ('Gift ideas', 'Amma: saree, Appa: watch'),
    ];
    final n = big || cols == 2 ? 1 : rows == 2 ? 2 : 3;
    Widget card((String, String) x) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: p.container, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            txt(x.$1, st(tt.titleSmall, p.onSurface)),
            if (!big) txt(x.$2, st(tt.bodySmall, p.onVariant), lines: cols == 2 ? 3 : 1),
          ]),
        );
    final side = cols == 4 && rows == 2;
    final cards = notes.take(n).map(card).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      header(Icons.sticky_note_2_outlined, l.wdgNotesTitle, slot: pill(Icons.add, cols == 4 && !big ? l.wdgAddNote : null, filled: true)),
      const SizedBox(height: 8),
      if (side || cols == 2)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (final (i, c) in cards.indexed) ...[if (i > 0) const SizedBox(width: 6), Expanded(child: c)],
        ])
      else
        for (final (i, c) in cards.indexed) ...[if (i > 0) const SizedBox(height: 6), c],
      if (rows >= 3) ...[
        const Spacer(),
        Align(alignment: Alignment.centerRight, child: Text(l.wdgViewAllNotes, style: st(tt.labelMedium, p.primary))),
      ],
    ]);
  }

  Widget _ask() => Row(children: [
        tile(Icons.auto_awesome, p.onPrimaryContainer, s: 40, bg: p.primaryContainer, circle: true),
        const SizedBox(width: 12),
        Expanded(child: txt(l.wdgAskHint, st(tt.bodyLarge, p.onVariant))),
      ]);

  Widget _today() {
    final head = header(Icons.today_outlined, big ? l.wdgToday : l.wdgTodayTitle, compact: rows == 1);
    final v = value(amt(1240), rows == 1 ? (big ? tt.titleMedium : tt.titleLarge) : (big ? tt.titleLarge : tt.headlineMedium));
    final week = small(l.wdgTodayWeek(amt(6820)));
    if (rows == 1) return oneRow(head, [v, if (!big) week]);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      head,
      const Spacer(),
      v,
      if (!big) ...[
        week,
        const SizedBox(height: 8),
        bar(.68, p.primary),
        const SizedBox(height: 4),
        small(l.wdgTodayLeft(amt(2180))),
      ],
    ]);
  }

  Widget _ledger() {
    final head = header(Icons.handshake_outlined, l.wdgNameLedger);
    final sp = big ? tt.titleMedium : tt.titleLarge;
    Widget col(String label, String v, Color c) =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [small(label), value(v, sp, c)]);
    final get = col(l.wdgLedgerGet, amt(12500), hide ? p.onSurface : p.income);
    final owe = col(l.wdgLedgerOwe, amt(8000), hide ? p.onSurface : p.expense);
    final next = '${l.wdgLedgerNext('Rahul')} · ${cols == 2 || big ? '' : '${amt(2500)} · '}5 Dec';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      head,
      Expanded(
        child: cols == 2
            ? Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                get,
                if (!big) ...[const SizedBox(height: 6), owe],
              ])
            : Row(children: [Expanded(child: get), Expanded(child: owe)]),
      ),
      if (!(big && cols == 2)) ...[
        Divider(height: 1, thickness: 1, color: p.outline),
        const SizedBox(height: 8),
        small(next),
      ],
    ]);
  }

  Widget _calendar(double contentH) {
    const lead = 5, today = 28;
    final weekdayH = 15 * fs.clamp(1.0, 2.0) + 10;
    const weeks = 5;
    final legend = rows >= 4 && !big;
    final rowH = ((contentH - headerH - weekdayH - (legend ? 20 : 0)) / weeks).clamp(14.0, 36.0);
    final numbers = !(big && rows == 3) && rowH >= 18;
    final letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    Color heat(int h) => h == 0 ? p.container : Color.alphaBlend(p.primary.withValues(alpha: _heatAlpha[h - 1]), p.surface);
    Widget cell(int i) {
      final d = i - lead + 1;
      if (d < 1 || d > 30) return const Expanded(child: SizedBox());
      final level = d > today ? 0 : _heat[d - 1];
      return Expanded(
        child: Container(
          height: rowH - 4,
          margin: const EdgeInsets.all(2),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: heat(level),
            borderRadius: BorderRadius.circular(KuberShape.small),
            border: d == today ? Border.all(color: p.primary, width: 2) : null,
          ),
          child: numbers ? Text('$d', style: st(tt.labelSmall, level >= 3 ? p.onPrimary : p.onVariant)) : null,
        ),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      header(Icons.calendar_month_outlined, month, slot: txt(amt(64160), st(tt.labelMedium, p.onVariant))),
      const SizedBox(height: 4),
      Row(children: [
        for (final x in letters) Expanded(child: Center(child: Text(x, style: st(tt.labelSmall, p.onVariant)))),
      ]),
      const SizedBox(height: 4),
      for (var w = 0; w < weeks; w++) Row(children: [for (var c = 0; c < 7; c++) cell(w * 7 + c)]),
      if (legend) ...[
        const Spacer(),
        Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          Text(l.wdgCalLess, style: st(tt.labelSmall, p.onVariant)),
          for (var h = 0; h < 5; h++)
            Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(color: heat(h), borderRadius: BorderRadius.circular(3)),
            ),
          Text(l.wdgCalMore, style: st(tt.labelSmall, p.onVariant)),
        ]),
      ],
    ]);
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.fracs, this.colors, this.track, this.stroke);

  final List<double> fracs;
  final List<Color> colors;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset(stroke / 2, stroke / 2) & Size(size.width - stroke, size.height - stroke);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawArc(rect, 0, math.pi * 2, false, base);
    var start = -math.pi / 2;
    for (var i = 0; i < fracs.length; i++) {
      final sweep = math.pi * 2 * fracs[i];
      canvas.drawArc(rect, start, math.max(0, sweep - (fracs.length > 1 ? 0.04 : 0)), false, base..color = colors[i]);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fracs != fracs || old.colors != colors || old.track != track || old.stroke != stroke;
}
