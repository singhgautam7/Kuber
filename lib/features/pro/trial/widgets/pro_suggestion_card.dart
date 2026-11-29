import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/l10n_ext.dart';
import '../../../../shared/widgets/kuber_list.dart';
import '../../../home_v2/widgets/suggestion_card.dart';
import '../trial_checklist.dart';
import '../trial_suggestions.dart';
import 'trial_checklist_sheet.dart';
import 'trial_common.dart';

/// Feature suggestion on History, Analytics and More (Home shows the same card
/// through the Home suggestion system): overline "Pro trial · N of 10 tried",
/// title, one line, See all + the action. Dismiss hides the feature for the
/// rest of the trial.
class ProSuggestionCard extends ConsumerWidget {
  const ProSuggestionCard({super.key, required this.feature});
  final ProTrialFeature feature;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final tried = ref.watch(triedFeaturesProvider).length;
    return SuggestionCardView(
      icon: feature.icon,
      tone: KuberTone.primary,
      overline: l.trialSuggOverline('$tried'),
      title: feature.suggTitle(l),
      body: feature.suggBody(l),
      actionLabel: feature.suggCta(l),
      onAction: () => context.push(feature.route),
      secondaryLabel: l.trialSuggSeeAll,
      onSecondary: () => showTrialChecklistSheet(context),
      dismissLabel: l.trialDismiss,
      onDismiss: () => ref.read(trialSuggestionsProvider.notifier).dismiss(feature),
    );
  }
}
