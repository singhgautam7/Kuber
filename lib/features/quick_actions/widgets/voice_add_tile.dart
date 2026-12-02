import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../transactions/providers/add_txn_prefs.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

/// Voice add in the + menu (v71.E1): always there, full width, outside the
/// configurable slots. primaryContainer, 28 dp corners, 80 dp min, a 52 dp mic
/// whose ring breathes three times after the sheet opens (Subtle: opacity
/// only, Off: none), and a one-time "New" badge.
class VoiceAddTile extends ConsumerStatefulWidget {
  final VoidCallback onTap;
  const VoiceAddTile({super.key, required this.onTap});

  @override
  ConsumerState<VoiceAddTile> createState() => _VoiceAddTileState();
}

class _VoiceAddTileState extends ConsumerState<VoiceAddTile>
    with SingleTickerProviderStateMixin {
  static const _cycle = Duration(milliseconds: 1600);
  static const _cycles = 3;

  late final AnimationController _ring = AnimationController(
    vsync: this,
    duration: _cycle * _cycles,
  );
  Timer? _delay;
  bool _started = false;

  /// Captured once, so the badge stays for this whole open even though the
  /// flag flips to seen right after the first frame.
  late final bool _showBadge = !ref.read(voiceAddBadgeSeenProvider);

  @override
  void initState() {
    super.initState();
    if (_showBadge) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.read(voiceAddBadgeSeenProvider.notifier).markSeen();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (KuberMotion.levelOf(context) == MotionLevel.off) return;
    _delay = Timer(const Duration(milliseconds: 250), () {
      if (mounted) _ring.forward();
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    _ring.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final expressive = KuberMotion.levelOf(context) == MotionLevel.expressive;
    return Semantics(
      button: true,
      excludeSemantics: true,
      label: '${context.l10n.scVoiceAddTitle}${_showBadge ? ', ${context.l10n.scNew}' : ''}',
      hint: context.l10n.scVoiceAddSub,
      onTap: widget.onTap,
      child: Pressable(
        child: Material(
          color: cs.primaryContainer,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(KuberShape.extraLarge),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: KuberInkWell(
            onTap: widget.onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 80),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
                child: Row(
                  children: [
                    _mic(cs, expressive),
                    const SizedBox(width: KuberSpace.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: KuberSpace.sm,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                context.l10n.scVoiceAddTitle,
                                style: theme.textTheme.titleMedium!.copyWith(
                                  color: cs.onPrimaryContainer,
                                ),
                              ),
                              if (_showBadge) _badge(context, theme),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.l10n.scVoiceAddSub,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: cs.onPrimaryContainer,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 22,
                      color: cs.onPrimaryContainer,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mic(ColorScheme cs, bool expressive) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Ring: 1 -> 1.18 (Expressive) and 34% -> 0, three times, then still.
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _ring,
              builder: (context, _) {
                final v = _ring.value;
                if (v == 0) return const SizedBox.shrink();
                final raw = v >= 1 ? 1.0 : (v * _cycles) % 1;
                final t = KuberMotion.curveEffects.transform(raw);
                return Opacity(
                  opacity: .34 * (1 - t),
                  child: Transform.scale(
                    scale: expressive ? 1 + .18 * t : 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: cs.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const SizedBox.expand(),
                    ),
                  ),
                );
              },
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(color: cs.primary, shape: BoxShape.circle),
            child: SizedBox.expand(
              child: Icon(Icons.mic_rounded, size: 26, color: cs.onPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(BuildContext context, ThemeData theme) {
    final cs = theme.colorScheme;
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: cs.onPrimaryContainer,
        borderRadius: BorderRadius.circular(KuberShape.full),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          context.l10n.scNew.toUpperCase(),
          style: theme.textTheme.labelSmall!.copyWith(
            color: cs.primaryContainer,
            letterSpacing: .6,
          ),
        ),
      ),
    );
  }
}
