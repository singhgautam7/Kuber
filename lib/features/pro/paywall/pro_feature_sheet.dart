import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../core/utils/locale_font.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/sheet_button_section.dart';
import 'pro_feature.dart';

/// What a Pro feature is, in a sheet: the icon large in an accent tile, one or
/// two sentences, four key points and "Take me there". Opened from a row of
/// the Pro page's table. "Take me there" closes the sheet and opens the
/// feature through its usual entry ([ProFeatureKey.open]), gate included.
/// Core features have nothing to open, so they get no button.
Future<void> showProFeatureSheet(
  BuildContext context,
  WidgetRef ref,
  ProFeatureKey feature,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: true,
    sheetAnimationStyle: kuberSheetStyle(context),
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => ProFeatureSheet(
      feature: feature,
      onTakeMeThere: () {
        Navigator.of(sheetContext).pop();
        if (context.mounted) feature.open(context, ref);
      },
    ),
  );
}

class ProFeatureSheet extends StatelessWidget {
  const ProFeatureSheet({
    super.key,
    required this.feature,
    required this.onTakeMeThere,
  });

  final ProFeatureKey feature;
  final VoidCallback onTakeMeThere;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    return KuberBottomSheet(
      title: feature.title(l),
      actions: feature.hasDestination
          ? SheetButtonSection(
              padding: EdgeInsets.zero,
              primary: SheetAction(
                label: l.v711ProTakeMeThere,
                icon: Icons.arrow_forward_rounded,
                onPressed: onTakeMeThere,
              ),
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: _Hero(icon: feature.icon)),
          const SizedBox(height: KuberSpace.xl),
          Text(
            feature.description(l),
            style: localeFont(
              fontSize: 16,
              color: cs.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: KuberSpace.xl),
          KuberGroup(
            children: [
              for (final (icon, text) in feature.points(l))
                KuberListRow(
                  leading: KuberIconTile(icon: icon, glyph: 20),
                  title: text,
                  titleLines: 3,
                ),
            ],
          ),
          const SizedBox(height: KuberSpace.lg),
        ],
      ),
    );
  }
}

/// The feature icon, large, in a tinted squircle (primaryContainer). Enters
/// with scale + fade: Expressive springs the scale, Subtle only fades, Off
/// shows the final frame. The controller is gone once the entry ends.
class _Hero extends StatefulWidget {
  const _Hero({required this.icon});
  final IconData icon;

  @override
  State<_Hero> createState() => _HeroState();
}

class _HeroState extends State<_Hero> with SingleTickerProviderStateMixin {
  AnimationController? _c;
  late Animation<double> _scale;
  late Animation<double> _fade;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    final level = KuberMotion.levelOf(context);
    if (level == MotionLevel.off) return;
    final subtle = level == MotionLevel.subtle;
    final spring = KuberMotion.spatialCurve(level, KuberMotion.defaultCurve);
    final c = AnimationController(
      vsync: this,
      duration: subtle ? KuberMotion.reducedFade : spring.settle,
    );
    _c = c;
    _fade = CurvedAnimation(
      parent: c,
      curve: subtle
          ? Curves.linear
          : const Interval(0, 0.4, curve: KuberMotion.curveEffects),
    );
    _scale = subtle
        ? const AlwaysStoppedAnimation(1.0)
        : Tween<double>(begin: 0.6, end: 1).animate(
            CurvedAnimation(parent: c, curve: spring),
          );
    c.forward().whenComplete(() {
      if (mounted) setState(() => _c = null);
      c.dispose();
    });
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget tile = KuberIconTile(
      icon: widget.icon,
      size: 88,
      glyph: 44,
      radius: 32,
      color: cs.primaryContainer,
      iconColor: cs.onPrimaryContainer,
    );
    final c = _c;
    if (c != null) {
      tile = FadeTransition(
        opacity: _fade,
        child: ScaleTransition(scale: _scale, child: tile),
      );
    }
    return RepaintBoundary(child: tile);
  }
}
