import 'package:kuber/core/utils/locale_font.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/motion/pressable.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import '../../../shared/widgets/kuber_list.dart';

/// Shared settings-list primitives, lifted verbatim from `settings_screen.dart`
/// so the Kuber Cards settings page reads identically to the main Settings page.
/// (The main screen aliases its old private names to these.)

/// Caps section heading (board 3.11: the shared section header style).
class SettingsSectionLabel extends StatelessWidget {
  final String label;
  const SettingsSectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: KuberSpace.sectionHeaderGap),
      child: Text(label.toUpperCase(), style: sectionHeaderStyle(context)),
    );
  }
}

/// Section descriptions are dropped in the M3 settings pattern (board 3.11);
/// kept as a no-op so call sites and their strings stay intact.
class SettingsSectionDescription extends StatelessWidget {
  final String text;
  const SettingsSectionDescription(this.text, {super.key});

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// Bordered card wrapping a column of [SettingsTile]s.
class SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const SettingsCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: KuberShape.cardR,
        side: BorderSide(color: cs.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

/// One block of a Settings page: optional caps heading, the rows in a card,
/// then the gap to the next block.
class SettingsBlock extends StatelessWidget {
  final String? title;
  final List<Widget> inline;
  final List<Widget> children;
  const SettingsBlock({super.key, this.title, this.inline = const [], required this.children});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) KuberSectionHeader(title: title!, inline: inline),
          KuberGroup(children: children),
        ],
      ),
    );
  }
}

/// One settings row: tinted 40 icon tile, label, optional subtitle, optional
/// trailing widget (chevron / switch). 56 tall, 72 with a subtitle. [disabled]
/// dims it.
class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool disabled;
  final bool destructive;

  /// Shown right after the label (a Beta pill).
  final Widget? labelTag;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.labelTag,
    this.disabled = false,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final dim = disabled ? 0.38 : 1.0;

    return KuberInkWell(
      onTap: onTap,
      press: PressKind.row,
      child: Container(
        constraints: BoxConstraints(
          minHeight: subtitle == null ? KuberSpace.listItem1 : KuberSpace.listItem2,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: KuberSpace.lg,
          vertical: KuberSpace.sm,
        ),
        child: Row(
          children: [
            // The same tinted squircle as Settings' group rows (user review).
            Opacity(
              opacity: dim,
              child: KuberIconTile(
                icon: icon,
                glyph: 22,
                tone: destructive ? KuberTone.error : KuberTone.secondary,
              ),
            ),
            const SizedBox(width: KuberSpace.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          label,
                          style: tt.titleMedium!.copyWith(
                            color: destructive ? cs.error : cs.onSurface.withValues(alpha: dim),
                          ),
                        ),
                      ),
                      if (labelTag case final Widget tag) ...[
                        const SizedBox(width: KuberSpace.sm),
                        tag,
                      ],
                    ],
                  ),
                  if (subtitle case final s?)
                    Text(
                      s,
                      style: tt.bodyMedium!.copyWith(
                        color: cs.onSurfaceVariant.withValues(alpha: disabled ? 0.6 : 1),
                      ),
                    ),
                ],
              ),
            ),
            if (trailing case final Widget t) ...[
              const SizedBox(width: KuberSpace.lg),
              // A long value never squeezes the title to a column of letters.
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.4),
                child: t,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
