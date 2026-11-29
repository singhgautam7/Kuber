import 'package:flutter/material.dart';

import '../../../core/motion/motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/kuber_chips.dart';
import '../services/quick_add_voice_controller.dart';
import 'quick_add_waveform.dart';
import '../../../shared/widgets/kuber_shape_loader.dart';

/// Full-screen voice overlay (listening / processing / error) per
/// voice-states.md. Reads the controller's notifiers so the waveform and
/// transcript update without rebuilding the host page.
class QuickAddVoiceOverlay extends StatelessWidget {
  final QuickAddVoiceController controller;
  final VoidCallback onStop;
  final VoidCallback onCancel;
  final VoidCallback onTypeInstead;
  final VoidCallback onRetry;
  final VoidCallback onAllowMic;
  final VoidCallback onOpenSettings;

  /// Opens the Quick Add how-to. Null hides the "Learn how to use it" button.
  final VoidCallback? onLearn;

  const QuickAddVoiceOverlay({
    super.key,
    required this.controller,
    required this.onStop,
    required this.onCancel,
    required this.onTypeInstead,
    required this.onRetry,
    required this.onAllowMic,
    required this.onOpenSettings,
    this.onLearn,
  });

  /// Spoken examples. Each one is checked against the parser in tests.
  static const examples = <String>[
    'Spent 250 on groceries',
    '120 petrol from cash',
    'Received 50000 salary',
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final reducedMotion = KuberMotion.levelOf(context) == MotionLevel.off;

    return ValueListenableBuilder<VoiceState>(
      valueListenable: controller.state,
      builder: (context, state, _) {
        if (state == VoiceState.idle) return const SizedBox.shrink();
        // Solid opaque base so the page never shows through the overlay; the
        // radial glow is a separate layer painted on top of that base.
        return Positioned.fill(
          child: Container(
            color: cs.surface,
            child: Stack(
              children: [
                if (state == VoiceState.listening)
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.28),
                          radius: 0.9,
                          colors: [
                            cs.primary.withValues(alpha: 0.28),
                            cs.surface.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(KuberSpace.lg),
                    child: switch (state) {
                      VoiceState.listening => _listening(
                        context,
                        cs,
                        reducedMotion,
                      ),
                      VoiceState.processing => _processing(context, cs),
                      VoiceState.error when controller.isUnavailable =>
                        _message(
                          context,
                          cs,
                          title: 'Voice add isn’t available on this phone',
                          body:
                              'This phone has no speech recognition. You can still type it.',
                          primary: null,
                        ),
                      VoiceState.error => _error(context, cs),
                      VoiceState.micOff => _message(
                        context,
                        cs,
                        title: 'Microphone is off',
                        body:
                            'Kuber needs the microphone to hear you. You can still type it.',
                        primary: AppButton(
                          label: 'Allow microphone',
                          type: AppButtonType.primary,
                          icon: Icons.mic_rounded,
                          height: 52,
                          fullWidth: true,
                          onPressed: onAllowMic,
                        ),
                      ),
                      VoiceState.micBlocked => _message(
                        context,
                        cs,
                        title: 'Microphone is blocked',
                        body:
                            'Turn it on in Android settings › Apps › Kuber › Permissions.',
                        primary: AppButton(
                          label: 'Open settings',
                          type: AppButtonType.primary,
                          icon: Icons.open_in_new_rounded,
                          height: 52,
                          fullWidth: true,
                          onPressed: onOpenSettings,
                        ),
                      ),
                      VoiceState.idle => const SizedBox.shrink(),
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _listening(BuildContext context, ColorScheme cs, bool reducedMotion) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QuickAddWaveform(
                    amplitude: controller.amplitude,
                    color: cs.primary,
                    reducedMotion: reducedMotion,
                  ),
                  const SizedBox(height: KuberSpace.xl),
                  ValueListenableBuilder<String>(
                    valueListenable: controller.transcript,
                    builder: (context, text, _) => Text(
                      text.isEmpty ? 'Listening…' : text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        height: 1.35,
                        color: text.isEmpty ? cs.onSurfaceVariant : cs.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(height: KuberSpace.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 13,
                        color: cs.onSurfaceVariant,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          'On-device · nothing leaves your phone',
                          style: TextStyle(
                            fontSize: 11,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: KuberSpace.lg),
                  ValueListenableBuilder<String>(
                    valueListenable: controller.transcript,
                    builder: (context, text, child) => AnimatedOpacity(
                      opacity: text.isEmpty ? 1 : 0,
                      duration: reducedMotion
                          ? KuberMotion.fxInstant
                          : KuberMotion.fxFast,
                      child: ExcludeSemantics(excluding: text.isNotEmpty, child: child),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: KuberSpace.sm,
                      runSpacing: KuberSpace.sm,
                      children: [
                        for (final e in examples)
                          KuberChip(label: '“$e”', showCheck: false, shrink: true, maxLines: 2),
                      ],
                    ),
                  ),
                  if (onLearn != null) ...[
                    const SizedBox(height: KuberSpace.md),
                    AppButton(
                      label: 'Learn how to use it',
                      type: AppButtonType.normal,
                      icon: Icons.help_outline_rounded,
                      height: 40,
                      onPressed: onLearn,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: KuberSpace.md),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Cancel',
                type: AppButtonType.outline,
                height: 56,
                fullWidth: true,
                onPressed: onCancel,
              ),
            ),
            const SizedBox(width: KuberSpace.md),
            Expanded(
              child: AppButton(
                label: 'Okay',
                type: AppButtonType.primary,
                height: 56,
                fullWidth: true,
                onPressed: onStop,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _processing(BuildContext context, ColorScheme cs) {
    return Column(
      children: [
        const Spacer(),
        QuickAddWaveform(
          amplitude: controller.amplitude,
          color: Theme.of(context).colorScheme.outlineVariant,
          frozen: true,
        ),
        const SizedBox(height: KuberSpace.xl),
        SizedBox(
          width: 22,
          height: 22,
          child: KuberShapeLoader(size: 22, color: cs.primary),
        ),
        const SizedBox(height: KuberSpace.md),
        Text(
          'Understanding…',
          style: TextStyle(fontSize: 16, color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: KuberSpace.sm),
        ValueListenableBuilder<String>(
          valueListenable: controller.transcript,
          builder: (context, text, _) => Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant),
          ),
        ),
        const Spacer(),
        SizedBox(
          height: 56,
          width: double.infinity,
          child: AppButton(
            label: 'Cancel',
            type: AppButtonType.normal,
            height: 56,
            fullWidth: true,
            onPressed: onCancel,
          ),
        ),
      ],
    );
  }

  /// v71.E1 state: 96 dp mic-off tile, title, body, then Type instead plus an
  /// optional primary action.
  Widget _message(
    BuildContext context,
    ColorScheme cs, {
    required String title,
    required String body,
    required Widget? primary,
  }) {
    final theme = Theme.of(context);
    final typeInstead = AppButton(
      label: 'Type instead',
      type: AppButtonType.outline,
      height: 52,
      fullWidth: true,
      onPressed: onTypeInstead,
    );
    return Column(
      children: [
        const Spacer(),
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: cs.secondaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.mic_off_rounded,
            size: 40,
            color: cs.onSecondaryContainer,
          ),
        ),
        const SizedBox(height: KuberSpace.xl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall!.copyWith(color: cs.onSurface),
        ),
        const SizedBox(height: KuberSpace.sm),
        Text(
          body,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge!.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        // Stacked, primary first: side by side the two labels do not fit a
        // 360 dp screen (design shows a row; deviation logged).
        ?primary,
        if (primary != null) const SizedBox(height: KuberSpace.sm),
        typeInstead,
      ],
    );
  }

  Widget _error(BuildContext context, ColorScheme cs) {
    return Column(
      children: [
        const Spacer(),
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: cs.error.withValues(alpha: 0.10),
            shape: BoxShape.circle,
            border: Border.all(color: cs.error.withValues(alpha: 0.40)),
          ),
          child: Icon(Icons.mic_off_rounded, size: 36, color: cs.error),
        ),
        const SizedBox(height: KuberSpace.lg),
        Text(
          'Didn’t catch that',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: cs.onSurface,
          ),
        ),
        const SizedBox(height: KuberSpace.sm),
        Text(
          'No speech detected. Try again in a quieter spot, or type it instead.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            height: 1.4,
            color: cs.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: 'Type instead',
                type: AppButtonType.outline,
                icon: Icons.keyboard_alt_outlined,
                height: 52,
                fullWidth: true,
                onPressed: onTypeInstead,
              ),
            ),
            const SizedBox(width: KuberSpace.md),
            Expanded(
              child: AppButton(
                label: 'Try again',
                type: AppButtonType.primary,
                icon: Icons.refresh_rounded,
                height: 52,
                fullWidth: true,
                onPressed: onRetry,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
