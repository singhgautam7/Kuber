import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/motion/motion.dart';
import '../../core/theme/app_theme.dart';

/// One line of text that is never cut off for good. When it fits, it is a
/// plain [Text]. When it doesn't, it scrolls slowly sideways like a headline
/// ticker (no touch needed): a pause, the whole text passes, it loops [loops]
/// times, then rests at the start with a soft edge. It runs again when the
/// text changes. Motion off: no movement, ellipsis. Screen readers always get
/// the full text.
///
/// ponytail: a bounded number of loops, not forever, so Home doesn't draw
/// frames while idle (performance.md); loop forever only if a screen needs it.
class KuberMarquee extends StatefulWidget {
  const KuberMarquee(this.text, {super.key, this.style, this.loops = 2});

  final String text;
  final TextStyle? style;
  final int loops;

  /// Pixels per second; slow enough to read.
  static const double speed = 36;
  static const Duration pause = Duration(milliseconds: 1400);
  static const double gap = 40;

  @override
  State<KuberMarquee> createState() => _KuberMarqueeState();
}

class _KuberMarqueeState extends State<KuberMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this);
  Object? _ranFor; // (text, width) the current run was started for
  Timer? _timer;
  int _left = 0;

  @override
  void dispose() {
    _timer?.cancel();
    _c.dispose();
    super.dispose();
  }

  void _start(double travel) {
    _timer?.cancel();
    _c
      ..stop()
      ..value = 0
      ..duration = Duration(milliseconds: (travel / KuberMarquee.speed * 1000).round());
    _left = widget.loops;
    _next();
  }

  void _next() {
    if (_left-- <= 0) return;
    _timer = Timer(KuberMarquee.pause, () {
      if (!mounted) return;
      _c.forward(from: 0).whenCompleteOrCancel(() {
        if (!mounted || _c.value < 1) return; // cancelled
        _c.value = 0; // the second copy sat exactly where the first started
        _next();
      });
    });
  }

  void _halt() {
    _timer?.cancel();
    _c.stop();
  }

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(widget.style);
    return Semantics(
      label: widget.text,
      excludeSemantics: true,
      child: LayoutBuilder(builder: (context, cons) {
        final tp = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1,
        )..layout();
        final textW = tp.width, textH = tp.height;
        tp.dispose();
        final still = KuberMotion.levelOf(context) == MotionLevel.off;
        if (textW <= cons.maxWidth || still) {
          _halt();
          _ranFor = null;
          return Text(widget.text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis);
        }
        final travel = textW + KuberMarquee.gap;
        final key = (widget.text, cons.maxWidth);
        if (_ranFor != key) {
          _ranFor = key;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _start(travel);
          });
        }
        final line = Text(widget.text, style: style, maxLines: 1, softWrap: false);
        // Opaque-to-clear mask; any opaque colour works for dstIn.
        final solid = Theme.of(context).colorScheme.onSurface;
        return RepaintBoundary(
          child: SizedBox(
            width: cons.maxWidth,
            height: textH,
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (r) => LinearGradient(
                  colors: [
                    solid.withValues(alpha: _c.value > 0 ? 0 : 1),
                    solid,
                    solid,
                    solid.withValues(alpha: 0),
                  ],
                  stops: const [0, 0.06, 0.9, 1],
                ).createShader(r),
                child: ClipRect(
                  child: OverflowBox(
                    alignment: AlignmentDirectional.centerStart,
                    maxWidth: double.infinity,
                    child: Transform.translate(
                      offset: Offset(-_c.value * travel * (Directionality.of(context) == TextDirection.rtl ? -1 : 1), 0),
                      // One copy at rest; the second only while it moves.
                      child: _c.value == 0
                          ? line
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [line, const SizedBox(width: KuberMarquee.gap), line],
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
