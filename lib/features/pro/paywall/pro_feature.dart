import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';
import '../../advanced_history/advanced_history_entry.dart';
import '../feature_gates/gate_sheet_advanced_analytics.dart';
import '../feature_gates/pro_gate.dart';

/// The rows of the Pro page's "What you get with Pro" table. The id of a
/// `ComparisonRow`; opens [showProFeatureSheet].
enum ProFeatureKey {
  analytics,
  dashboard,
  sms,
  reminders,
  backups,
  themes,
  notes,
  ask,
  cards,
  core;

  /// Core features are always free and have no screen of their own.
  bool get hasDestination => this != core;

  String title(AppLocalizations l) => switch (this) {
        analytics => l.v711ProAnalyticsName,
        dashboard => l.v711ProDashboardName,
        sms => l.v711ProSmsName,
        reminders => l.v711ProRemindersName,
        backups => l.v711ProBackupsName,
        themes => l.v711ProThemesName,
        notes => l.v711ProNotesName,
        ask => l.v711ProAskName,
        cards => l.v711ProCardsName,
        core => l.v711ProCoreName,
      };

  String description(AppLocalizations l) => switch (this) {
        analytics => l.v711ProAnalyticsDesc,
        dashboard => l.v711ProDashboardDesc,
        sms => l.v711ProSmsDesc,
        reminders => l.v711ProRemindersDesc,
        backups => l.v711ProBackupsDesc,
        themes => l.v711ProThemesDesc,
        notes => l.v711ProNotesDesc,
        ask => l.v711ProAskDesc,
        cards => l.v711ProCardsDesc,
        core => l.v711ProCoreDesc,
      };

  /// Same icon as the table row.
  IconData get icon => switch (this) {
        analytics => Icons.insert_chart_outlined_rounded,
        dashboard => Icons.dashboard_customize_outlined,
        sms => Icons.sms_outlined,
        reminders => Icons.notifications_active_outlined,
        backups => Icons.backup_outlined,
        themes => Icons.palette_outlined,
        notes => Icons.sticky_note_2_outlined,
        ask => Icons.auto_awesome_rounded,
        cards => Icons.credit_card_rounded,
        core => Icons.favorite_border_rounded,
      };

  /// Four key points, each with its own icon.
  List<(IconData, String)> points(AppLocalizations l) => switch (this) {
        analytics => [
            (Icons.show_chart_rounded, l.v711ProAnalyticsP1),
            (Icons.trending_up_rounded, l.v711ProAnalyticsP2),
            (Icons.savings_outlined, l.v711ProAnalyticsP3),
            (Icons.radar_rounded, l.v711ProAnalyticsP4),
          ],
        dashboard => [
            (Icons.filter_list_rounded, l.v711ProDashboardP1),
            (Icons.bar_chart_rounded, l.v711ProDashboardP2),
            (Icons.bookmark_border_rounded, l.v711ProDashboardP3),
            (Icons.phone_android_rounded, l.v711ProDashboardP4),
          ],
        sms => [
            (Icons.search_rounded, l.v711ProSmsP1),
            (Icons.fact_check_outlined, l.v711ProSmsP2),
            (Icons.content_paste_rounded, l.v711ProSmsP3),
            (Icons.all_inclusive_rounded, l.v711ProSmsP4),
          ],
        reminders => [
            (Icons.alarm_rounded, l.v711ProRemindersP1),
            (Icons.repeat_rounded, l.v711ProRemindersP2),
            (Icons.notifications_active_outlined, l.v711ProRemindersP3),
            (Icons.tune_rounded, l.v711ProRemindersP4),
          ],
        backups => [
            (Icons.event_repeat_rounded, l.v711ProBackupsP1),
            (Icons.folder_open_rounded, l.v711ProBackupsP2),
            (Icons.history_rounded, l.v711ProBackupsP3),
            (Icons.touch_app_outlined, l.v711ProBackupsP4),
          ],
        themes => [
            (Icons.palette_outlined, l.v711ProThemesP1),
            (Icons.contrast_rounded, l.v711ProThemesP2),
            (Icons.visibility_outlined, l.v711ProThemesP3),
            (Icons.favorite_border_rounded, l.v711ProThemesP4),
          ],
        notes => [
            (Icons.calculate_outlined, l.v711ProNotesP1),
            (Icons.format_list_bulleted_rounded, l.v711ProNotesP2),
            (Icons.push_pin_outlined, l.v711ProNotesP3),
            (Icons.all_inclusive_rounded, l.v711ProNotesP4),
          ],
        ask => [
            (Icons.restaurant_outlined, l.v711ProAskP1),
            (Icons.add_card_rounded, l.v711ProAskP2),
            (Icons.lock_outline_rounded, l.v711ProAskP3),
            (Icons.all_inclusive_rounded, l.v711ProAskP4),
          ],
        cards => [
            (Icons.enhanced_encryption_outlined, l.v711ProCardsP1),
            (Icons.pin_outlined, l.v711ProCardsP2),
            (Icons.wallet_outlined, l.v711ProCardsP3),
            (Icons.all_inclusive_rounded, l.v711ProCardsP4),
          ],
        core => [
            (Icons.receipt_long_outlined, l.v711ProCoreP1),
            (Icons.history_rounded, l.v711ProCoreP2),
            (Icons.ios_share_rounded, l.v711ProCoreP3),
            (Icons.widgets_outlined, l.v711ProCoreP4),
          ],
      };

  /// Opens the feature through the same entry the app uses today (More tab):
  /// the same route and the same gate, so a free user gets exactly today's
  /// behaviour (gate sheet or the free limit inside the feature). No-op for
  /// [core].
  void open(BuildContext context, WidgetRef ref) {
    switch (this) {
      case analytics:
        if (proGate(context, ref, showAdvancedAnalyticsGateSheet)) {
          context.push('/advanced-analytics');
        }
      case dashboard:
        openAdvancedHistory(context, ref);
      case sms:
        context.push('/more/sms-import');
      case reminders:
        context.push('/more/reminders');
      case backups:
        context.push('/more/data/automatic-backups');
      case themes:
        context.push('/more/settings/theme');
      case notes:
        context.push('/more/notes');
      case ask:
        context.push('/more/ask-kuber');
      case cards:
        context.push('/cards');
      case core:
        break;
    }
  }
}
