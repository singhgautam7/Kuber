import 'package:flutter/material.dart';

import '../../../core/services/widget_sync_plan.dart';
import '../../../l10n/app_localizations.dart';

/// Gallery groups (handoff Part F, board F18).
enum WidgetGroup { glance, lists, charts, shortcuts }

/// One home-screen widget design in the gallery, the settings preview and the
/// detail sheet: its kind, group, layout sizes (cols x rows, default first
/// marked by [main]) and glyph. Names and descriptions come from l10n.
class WidgetSpec {
  const WidgetSpec(this.kind, this.group, this.sizes, this.main, this.icon, {this.isNew = false});

  final WidgetKind kind;
  final WidgetGroup group;
  final List<(int, int)> sizes;

  /// Index in [sizes] of the size a fresh placement gets.
  final int main;
  final IconData icon;
  final bool isNew;

  (int, int) get defaultSize => sizes[main];

  /// The provider a pin request targets: the first of the kind, never a
  /// retired 7.0 provider (those only keep placed instances working).
  String get provider => kind.providers.first;
}

/// The 16 designs in gallery order. The retired Chart (7 days), Quick Actions
/// 4x1 and Quick Actions Extended are not here: their providers stay
/// registered natively and render the new designs.
const List<WidgetSpec> kWidgetSpecs = [
  WidgetSpec(WidgetKind.net, WidgetGroup.glance, [(2, 1), (2, 2), (4, 2)], 1, Icons.account_balance_wallet_outlined),
  WidgetSpec(WidgetKind.account, WidgetGroup.glance, [(2, 1), (2, 2)], 1, Icons.account_balance_wallet_outlined),
  WidgetSpec(WidgetKind.today, WidgetGroup.glance, [(2, 1), (2, 2)], 0, Icons.today_outlined, isNew: true),
  WidgetSpec(WidgetKind.ledger, WidgetGroup.glance, [(2, 2), (4, 2)], 0, Icons.handshake_outlined, isNew: true),
  WidgetSpec(WidgetKind.sms, WidgetGroup.glance, [(1, 1), (2, 1)], 1, Icons.sms_outlined),
  WidgetSpec(WidgetKind.events, WidgetGroup.lists, [(2, 2), (4, 2), (4, 3)], 1, Icons.event_outlined),
  WidgetSpec(WidgetKind.recent, WidgetGroup.lists, [(4, 2), (4, 3), (4, 4)], 1, Icons.receipt_long_outlined),
  WidgetSpec(WidgetKind.budget, WidgetGroup.lists, [(2, 2), (4, 2), (4, 3)], 2, Icons.pie_chart_outline),
  WidgetSpec(WidgetKind.notes, WidgetGroup.lists, [(2, 2), (4, 2), (4, 3)], 2, Icons.sticky_note_2_outlined),
  WidgetSpec(WidgetKind.trends, WidgetGroup.charts, [(2, 2), (4, 2), (4, 3)], 1, Icons.show_chart),
  WidgetSpec(WidgetKind.donut, WidgetGroup.charts, [(2, 2), (4, 2)], 1, Icons.donut_large),
  WidgetSpec(WidgetKind.calendar, WidgetGroup.charts, [(4, 3), (4, 4)], 0, Icons.calendar_month_outlined, isNew: true),
  WidgetSpec(WidgetKind.quick, WidgetGroup.shortcuts, [(4, 1), (2, 2), (4, 2)], 0, Icons.add),
  WidgetSpec(WidgetKind.ask, WidgetGroup.shortcuts, [(4, 1)], 0, Icons.auto_awesome, isNew: true),
  WidgetSpec(WidgetKind.voice, WidgetGroup.shortcuts, [(1, 1)], 0, Icons.mic, isNew: true),
  WidgetSpec(WidgetKind.quickAdd, WidgetGroup.shortcuts, [(1, 1)], 0, Icons.add, isNew: true),
];

WidgetSpec specOf(WidgetKind k) => kWidgetSpecs.firstWhere((s) => s.kind == k);

WidgetSpec? specById(String id) {
  for (final s in kWidgetSpecs) {
    if (s.kind.id == id) return s;
  }
  return null;
}

String widgetName(AppLocalizations l, WidgetKind k) => switch (k) {
      WidgetKind.net => l.wdgNameNet,
      WidgetKind.account => l.wdgNameAccount,
      WidgetKind.sms => l.wdgNameSms,
      WidgetKind.events => l.wdgNameEvents,
      WidgetKind.recent => l.wdgNameRecent,
      WidgetKind.quick => l.wdgNameQuick,
      WidgetKind.trends => l.wdgNameTrends,
      WidgetKind.donut => l.wdgNameDonut,
      WidgetKind.budget => l.wdgNameBudget,
      WidgetKind.notes => l.wdgNameNotes,
      WidgetKind.ask => l.wdgNameAsk,
      WidgetKind.voice => l.wdgNameVoice,
      WidgetKind.quickAdd => l.wdgNameQadd,
      WidgetKind.today => l.wdgNameToday,
      WidgetKind.ledger => l.wdgNameLedger,
      WidgetKind.calendar => l.wdgNameCal,
    };

String widgetDesc(AppLocalizations l, WidgetKind k) => switch (k) {
      WidgetKind.net => l.wdgDescNet,
      WidgetKind.account => l.wdgDescAccount,
      WidgetKind.sms => l.wdgDescSms,
      WidgetKind.events => l.wdgDescEvents,
      WidgetKind.recent => l.wdgDescRecent,
      WidgetKind.quick => l.wdgDescQuick,
      WidgetKind.trends => l.wdgDescTrends,
      WidgetKind.donut => l.wdgDescDonut,
      WidgetKind.budget => l.wdgDescBudget,
      WidgetKind.notes => l.wdgDescNotes,
      WidgetKind.ask => l.wdgDescAsk,
      WidgetKind.voice => l.wdgDescVoice,
      WidgetKind.quickAdd => l.wdgDescQadd,
      WidgetKind.today => l.wdgDescToday,
      WidgetKind.ledger => l.wdgDescLedger,
      WidgetKind.calendar => l.wdgDescCal,
    };

String widgetGroupName(AppLocalizations l, WidgetGroup g) => switch (g) {
      WidgetGroup.glance => l.wdgGalGlance,
      WidgetGroup.lists => l.wdgGalLists,
      WidgetGroup.charts => l.wdgGalCharts,
      WidgetGroup.shortcuts => l.wdgGalShortcuts,
    };

String sizeLabel((int, int) s) => '${s.$1}×${s.$2}';
