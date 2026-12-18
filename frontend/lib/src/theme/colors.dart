import 'package:flutter/material.dart';

/// SAHARA brand color palette.
///
/// Inspired by the brand reference: deep navy "Primary" used for trust and
/// calm, a warm red for the heart / care symbolism, and a soft pink
/// background to feel welcoming and gentle.
class SaharaColors {
  const SaharaColors._();

  // Primary - deep navy blue (trust, calm, professional).
  static const Color primary = Color(0xFF003BA1);
  static const Color primaryDark = Color(0xFF002C7A);
  static const Color primarySoft = Color(0xFFE8EEFA);

  // Tertiary - warm caring red (the heart, the human touch).
  static const Color tertiary = Color(0xFFD11A2A);
  static const Color tertiarySoft = Color(0xFFFBE4E6);

  // Secondary - deep green (positive feedback / success).
  static const Color secondary = Color(0xFF006644);
  static const Color secondarySoft = Color(0xFFE2F2EB);

  // Neutral text and surfaces.
  static const Color neutral = Color(0xFF1A1A1A);
  static const Color neutralMuted = Color(0xFF555555);
  static const Color neutralSoft = Color(0xFF8A8A8A);
  static const Color border = Color(0xFFD9D9D9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFFF5F6); // Soft pink wash
  static const Color backgroundCard = Color(0xFFFFFFFF);

  // Splash / brand background.
  static const Color splashBackground = Color(0xFFFCE4E7);
  static const Color splashAccent = Color(0xFFFFC1C8);
}
