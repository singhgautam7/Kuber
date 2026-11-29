import 'package:flutter/material.dart';

import '../../core/motion/kuber_haptics.dart';
import '../../core/motion/pressable.dart';
import 'kuber_list.dart' show kuberPressedLayer;

/// The one tap response of every tappable surface (History row reference):
/// optional [Pressable] scale, an [InkWell] clipped to [borderRadius] (the
/// surface's own shape), the shared pressed layer and the theme's InkSparkle.
///
/// Haptics stay with the caller, except [onLongPress], which fires the
/// long-press haptic like the rest of the app. Set [press] for the scale
/// (null: no scale, e.g. when an outer [Pressable] already wraps the whole
/// surface). Set [material] when no Material sits between this and the
/// surface's decoration (it supplies the ink layer and clips to the radius).
class KuberInkWell extends StatelessWidget {
  const KuberInkWell({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.borderRadius,
    this.press,
    this.material = false,
    this.enabled = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// The surface's own radius. Null: square, clipped by the parent surface.
  final BorderRadius? borderRadius;
  final PressKind? press;
  final bool material;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget ink = InkWell(
      borderRadius: borderRadius,
      overlayColor: kuberPressedLayer(cs),
      onTap: enabled ? onTap : null,
      onLongPress: enabled && onLongPress != null
          ? () {
              KuberHaptics.longPress();
              onLongPress!();
            }
          : null,
      child: child,
    );
    if (material) {
      ink = Material(
        type: MaterialType.transparency,
        borderRadius: borderRadius,
        clipBehavior: borderRadius == null ? Clip.none : Clip.antiAlias,
        child: ink,
      );
    }
    return press == null ? ink : Pressable(kind: press!, child: ink);
  }
}
