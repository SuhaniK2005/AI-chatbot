import 'package:flutter/material.dart';

import '../theme/colors.dart';

/// The SAHARA logo.
///
/// The final asset `assets/images/sahara_logo.png` is the source of truth.
/// Until the asset is provided, this widget renders a clearly marked
/// placeholder that visually echoes the brand (red heart cradled in a hand)
/// using vector primitives so the screen looks complete and the asset is
/// trivial to drop in later.
class SaharaLogo extends StatelessWidget {
  const SaharaLogo({
    super.key,
    this.size = 160,
    this.placeholderLabel = true,
  });

  final double size;
  final bool placeholderLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: SaharaColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: SaharaColors.surface, width: 1),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/sahara_logo.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _SaharaLogoPlaceholder(
            size: size - 6,
            showLabel: placeholderLabel,
          ),
        ),
      ),
    );
  }
}

/// Placeholder logo. Renders the brand mark with `CustomPainter` so the
/// splash / welcome screens look complete before the real PNG arrives.
///
/// Replace by adding `sahara_logo.png` to `assets/images/` — the
/// [SaharaLogo] widget will pick it up automatically.
class _SaharaLogoPlaceholder extends StatelessWidget {
  const _SaharaLogoPlaceholder({required this.size, required this.showLabel});

  final double size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: SaharaColors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: SaharaColors.tertiarySoft,
              width: 2,
            ),
          ),
        ),
        SizedBox(
          width: size * 0.7,
          height: size * 0.7,
          child: CustomPaint(
            painter: _HeartInHandPainter(),
          ),
        ),
        if (showLabel)
          Positioned(
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: SaharaColors.tertiarySoft,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'LOGO',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: SaharaColors.tertiary,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _HeartInHandPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Hand
    final handPath = Path()
      ..moveTo(w * 0.10, h * 0.85)
      ..quadraticBezierTo(w * 0.05, h * 0.65, w * 0.25, h * 0.65)
      ..lineTo(w * 0.75, h * 0.65)
      ..quadraticBezierTo(w * 0.95, h * 0.65, w * 0.90, h * 0.85)
      ..quadraticBezierTo(w * 0.50, h * 0.95, w * 0.10, h * 0.85)
      ..close();
    final handPaint = Paint()..color = SaharaColors.surface;
    canvas.drawShadow(handPath, Colors.black26, 3, true);
    canvas.drawPath(handPath, handPaint);

    // Heart
    final heartPath = Path()
      ..moveTo(w * 0.50, h * 0.80)
      ..cubicTo(w * 0.10, h * 0.55, w * 0.10, h * 0.20, w * 0.50, h * 0.30)
      ..cubicTo(w * 0.90, h * 0.20, w * 0.90, h * 0.55, w * 0.50, h * 0.80)
      ..close();
    final heartPaint = Paint()..color = SaharaColors.tertiary;
    canvas.drawPath(heartPath, heartPaint);

    // Caregiver silhouette inside heart
    final figurePaint = Paint()..color = SaharaColors.neutral;
    final cx = w * 0.50;
    canvas.drawCircle(Offset(cx, h * 0.40), w * 0.04, figurePaint);
    final body = Path()
      ..moveTo(cx - w * 0.06, h * 0.55)
      ..lineTo(cx + w * 0.06, h * 0.55)
      ..lineTo(cx + w * 0.04, h * 0.72)
      ..lineTo(cx - w * 0.04, h * 0.72)
      ..close();
    canvas.drawPath(body, figurePaint);

    // Cane
    final canePaint = Paint()
      ..color = SaharaColors.neutral
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(cx + w * 0.07, h * 0.45),
      Offset(cx + w * 0.07, h * 0.72),
      canePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
