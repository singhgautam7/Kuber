import 'package:flutter/material.dart';

import 'app_button.dart';

/// "Add new category / account" at the foot of a picker sheet: the shared
/// outline [AppButton] (same ripple and press morph as every button). Goes in
/// [KuberBottomSheet.actions], which supplies the padding and the fade.
class AddNewButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const AddNewButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => AppButton(
        label: label,
        icon: Icons.add_rounded,
        type: AppButtonType.outline,
        fullWidth: true,
        onPressed: onTap,
      );
}
