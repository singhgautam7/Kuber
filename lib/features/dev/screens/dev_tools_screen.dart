import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:kuber/core/motion/route_styles.dart';
import 'package:flutter/material.dart';
import '../../home_v2/services/home_v2_dev_tools.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/locale_font.dart' show sectionHeaderStyle;
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/timed_snackbar.dart';
import '../../pro/debug/billing_diagnostic_sheet.dart';
import '../../pro/debug/entitlement_override.dart';
import '../../pro/debug/entitlement_override_sheet.dart';
import '../../pro/services/billing_diagnostics.dart';
import '../providers/dev_mode_provider.dart';
import '../services/dev_notification_tools.dart';
import '../../../core/database/isar_service.dart';
import '../../transactions/services/linked_mismatch_check.dart';

class DevToolsScreen extends ConsumerWidget {
  const DevToolsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;

    final tt = Theme.of(context).textTheme;
    final m = context.kuberMoney;
    Widget row(
      IconData icon,
      String label,
      String subtitle,
      VoidCallback onTap, {
      Widget trailing = const KuberChevron(),
    }) => KuberListRow(
      leading: KuberIconTile(icon: icon, tone: KuberTone.neutral),
      title: label,
      subtitle: subtitle,
      trailing: trailing,
      onTap: onTap,
    );
    Widget section(String title, List<Widget> rows, {bool danger = false}) =>
        Padding(
          padding: const EdgeInsets.only(top: KuberSpace.sectionGap - 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  bottom: KuberSpace.sectionHeaderGap,
                ),
                child: Text(
                  title,
                  style: danger
                      ? sectionHeaderStyle(context).copyWith(color: cs.error)
                      : sectionHeaderStyle(context),
                ),
              ),
              KuberGroup(children: rows),
            ],
          ),
        );

    return Scaffold(
      backgroundColor: cs.surface,
      body: KuberHeaderPage(
        header: const KuberAppBar(showBack: true, title: 'Developer Tools'),
        body: ListView(
          padding: EdgeInsets.fromLTRB(
            KuberSpace.screenMargin,
            0,
            KuberSpace.screenMargin,
            KuberSpace.xl + MediaQuery.of(context).padding.bottom,
          ),
          children: [
            KuberHeaderPage.gap(),
            Container(
              padding: const EdgeInsets.all(KuberSpace.lg),
              decoration: BoxDecoration(
                color: m.warningContainer,
                borderRadius: KuberShape.largeR,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.construction_rounded,
                    size: 20,
                    color: m.onWarningContainer,
                  ),
                  const SizedBox(width: KuberSpace.md),
                  Expanded(
                    child: Text(
                      'These tools are for development and debugging only. '
                      'Not intended for regular use.',
                      style: tt.bodyMedium!.copyWith(
                        color: m.onWarningContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            section('TROUBLESHOOT', [
              row(
                Icons.build_outlined,
                'Troubleshoot',
                'Fix data and suggestion issues',
                () => context.push('/more/troubleshoot'),
              ),
              row(
                Icons.receipt_long_outlined,
                'Copy Billing Diagnostics',
                'Copy recent Play Billing logs and device metadata',
                () async {
                  final report = await BillingDiagnostics.instance
                      .generateDiagnosticsReport();
                  await Clipboard.setData(ClipboardData(text: report));
                  if (context.mounted) {
                    showKuberSnackBar(
                      context,
                      'Billing diagnostics copied to clipboard',
                    );
                  }
                },
                trailing: Icon(
                  Icons.copy_rounded,
                  size: 20,
                  color: cs.onSurfaceVariant,
                ),
              ),
            ]),
            // Home v2 (specs/home-v2): test every state by hand.
            section('HOME V2', [
              row(
                Icons.restart_alt_rounded,
                'Reset Home v2 onboarding',
                'New-install Home: v2 widgets, Get started, no suggestion state',
                () => resetHomeV2Onboarding(context, ref),
              ),
              row(
                Icons.play_arrow_rounded,
                'Run suggestion rules now',
                'Real rules on this data, skipping the 24 h and daily waits',
                () => runSuggestionRulesNow(context, ref),
              ),
              row(
                Icons.play_circle_outline_rounded,
                'Reset Why Kuber',
                'Clear "tour seen" and the Home card dismissal',
                () => resetWhyKuber(context, ref),
              ),
              row(
                Icons.sync_alt_rounded,
                'Re-run update migration',
                'Treat this install as an existing user and migrate again',
                () => rerunUpdateMigration(context, ref),
              ),
              row(
                Icons.lightbulb_outline_rounded,
                'Force suggestion',
                'Show any suggestion card now with sample data',
                () => showForceSuggestionSheet(context, ref),
              ),
            ]),
            // Notification tap routing (specs/fixes/user-feedback-oct-2026.md).
            section('NOTIFICATIONS', [
              row(
                Icons.notifications_active_outlined,
                'Seed test notifications',
                'One of every type, an old-style row and a deleted item',
                () async {
                  final n = await seedTestNotifications(ref.read(isarProvider));
                  if (context.mounted) {
                    showKuberSnackBar(context, 'Added $n test notifications');
                  }
                },
              ),
              row(
                Icons.notification_add_outlined,
                'Post system notification',
                'Tap it from the shade to test routing',
                () async {
                  final ok =
                      await postTestSystemNotification(ref.read(isarProvider));
                  if (context.mounted && !ok) {
                    showKuberSnackBar(context, 'Load demo data first',
                        isError: true);
                  }
                },
              ),
            ]),
            section('MONEY SCHEDULES', [
              row(
                Icons.event_repeat_rounded,
                'Schedule debug',
                'Every rule, EMI and SIP: sentence, next 12 dates, migration status',
                () => context.push('/more/dev-tools/schedule-debug'),
              ),
              row(
                Icons.sync_rounded,
                'Background tasks',
                'Last runs, durations, failures. Run now',
                () => context.push('/more/dev-tools/background-tasks'),
              ),
            ]),
            section('DATABASE', [
              row(
                Icons.storage_outlined,
                'DB Explorer',
                'Browse Isar collections (read-only)',
                () => context.push('/more/dev-tools/db-explorer'),
              ),
              if (kDebugMode)
                row(
                  Icons.link_rounded,
                  'Check linked transactions',
                  'Read-only: linked rows that disagree with their source',
                  () async {
                    final found =
                        await checkLinkedTransactions(ref.read(isarProvider));
                    if (!context.mounted) return;
                    await showDialog<void>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text('${found.length} mismatches'),
                        content: SingleChildScrollView(
                          child: Text(found.isEmpty
                              ? 'All linked transactions agree with their source.'
                              : found.join('\n')),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ]),
            // QA/debug only: force entitlement states to exercise the Pro gates
            // without a real Play Billing purchase. Const false in Play builds,
            // so this block is tree-shaken out there.
            if (kEntitlementOverrideEnabled)
              section('ENTITLEMENT (QA)', [
                row(
                  Icons.workspace_premium_outlined,
                  'Entitlement Override',
                  'Force Free / Monthly / Yearly / Lifetime',
                  () => showEntitlementOverrideSheet(context),
                ),
                row(
                  Icons.fact_check_outlined,
                  'Billing Diagnostic',
                  'Read-only queryPurchases() vs resolver',
                  () => showBillingDiagnosticSheet(context),
                ),
              ]),
            section('DANGER ZONE', [
              KuberListRow(
                leading: const KuberIconTile(
                  icon: Icons.developer_mode_outlined,
                  tone: KuberTone.error,
                ),
                title: 'Disable Dev Tools',
                subtitle: 'Hide developer tools from the app',
                destructive: true,
                onTap: () => _showDisableConfirmation(context, ref),
              ),
            ], danger: true),
          ],
        ),
      ),
    );
  }

  Future<void> _showDisableConfirmation(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final cs = Theme.of(context).colorScheme;
    final result = await showDialog<bool>(
      animationStyle: kuberDialogStyle(context),
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Disable Dev Tools?'),
        content: const Text(
          'You can re-enable by tapping the version number 7 times.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: cs.error,
              foregroundColor: cs.onError,
            ),
            child: const Text('Disable'),
          ),
        ],
      ),
    );

    if (result == true && context.mounted) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('kuber_dev_mode', false);
      ref.invalidate(devModeProvider);

      if (context.mounted) {
        context.pop();
        showKuberSnackBar(context, 'Dev Tools disabled');
      }
    }
  }
}
