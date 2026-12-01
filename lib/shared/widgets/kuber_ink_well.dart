import 'package:flutter/material.dart';

import '../../core/motion/kuber_haptics.dart';
import '../../core/motion/pressable.dart';
import '../../core/theme/app_theme.dart' show KuberShape;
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
    this.inset = 0,
  });

  /// A row inside a [KuberGroup] (or any filled list surface), drawn exactly
  /// like the History row: press scale .98 and the state layer inset
  /// [rowInset] dp with 16 dp corners, so the ripple never runs square into
  /// the group's edges. The inset is paint-only: layout does not change.
  const KuberInkWell.row({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
  })  : borderRadius = KuberShape.largeR,
        press = PressKind.row,
        material = false,
        inset = rowInset;

  /// The History row's state-layer inset.
  static const double rowInset = 4;

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// The surface's own radius. Null: square, clipped by the parent surface.
  final BorderRadius? borderRadius;
  final PressKind? press;
  final bool material;
  final bool enabled;

  /// Paint-only inset of the state layer and splash from the widget's edges
  /// (layout unchanged). Used with [borderRadius]; see [KuberInkWell.row].
  final double inset;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Widget ink = InkWell(
      borderRadius: borderRadius,
      customBorder: inset > 0
          ? _InsetBorder(inset, borderRadius ?? BorderRadius.zero)
          : null,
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

/// A rounded rect [inset] dp inside the ink's box: the highlight and splash
/// clip to it, so a full-bleed row gets the History row's inset state layer
/// without changing its layout.
class _InsetBorder extends ShapeBorder {
  const _InsetBorder(this.inset, this.radius);

  final double inset;
  final BorderRadius radius;

  Path _path(Rect rect) =>
      Path()..addRRect(radius.toRRect(rect.deflate(inset)));

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => _InsetBorder(inset * t, radius * t);

  @override
  bool operator ==(Object other) =>
      other is _InsetBorder && other.inset == inset && other.radius == radius;

  @override
  int get hashCode => Object.hash(inset, radius);
}
