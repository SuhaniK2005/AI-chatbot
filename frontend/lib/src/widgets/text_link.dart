import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// A simple, clearly labeled text link styled as a large tappable target.
///
/// Plain `TextButton` is often too small visually for older users; this
/// widget gives a clearly underlined, large-font affordance while still
/// behaving like a text button (no filled background).
class SaharaTextLink extends StatelessWidget {
  const SaharaTextLink({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = SaharaColors.primary,
    this.underline = true,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final bool underline;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: const Size(64, 56),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        foregroundColor: color,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 8),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              decoration: underline ? TextDecoration.underline : null,
              decorationColor: color,
            ),
          ),
        ],
      ),
    );
  }
}
