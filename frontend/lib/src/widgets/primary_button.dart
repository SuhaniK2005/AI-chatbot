import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// Large, accessible primary action button.
///
/// Defaults to 64px tall (well above the 48dp Material minimum) so older
/// users can tap it comfortably. Shows a spinner when [isBusy] is true.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isBusy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final disabled = onPressed == null || isBusy;

    return SizedBox(
      width: double.infinity,
      height: 64,
      child: FilledButton(
        onPressed: disabled ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: SaharaColors.primary,
          foregroundColor: SaharaColors.surface,
          disabledBackgroundColor: SaharaColors.primary.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: isBusy
            ? const SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(SaharaColors.surface),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 26),
                    const SizedBox(width: 12),
                  ],
                  Text(
                    label,
                    style: theme.textTheme.labelLarge,
                  ),
                ],
              ),
      ),
    );
  }
}
