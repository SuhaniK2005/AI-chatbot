import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

/// Typography scale tuned for older adults.
///
/// The base text size is intentionally larger than Material defaults so that
/// users with reduced vision can comfortably read every label. We use
/// Atkinson Hyperlegible where available because it is specifically
/// designed for low-vision readability.
class SaharaTypography {
  const SaharaTypography._();

  static TextTheme buildTextTheme(Brightness brightness) {
    final base = brightness == Brightness.dark
        ? ThemeData(brightness: Brightness.dark).textTheme
        : ThemeData.light().textTheme;

    TextStyle? heading(
      Color color, {
      double size = 30,
      FontWeight weight = FontWeight.w800,
    }) {
      return GoogleFonts.atkinsonHyperlegible(
        textStyle: base.headlineMedium?.copyWith(
          color: color,
          fontSize: size,
          fontWeight: weight,
          height: 1.2,
          letterSpacing: 0.2,
        ),
      );
    }

    TextStyle? body(
      Color color, {
      double size = 20,
      FontWeight weight = FontWeight.w400,
    }) {
      return GoogleFonts.atkinsonHyperlegible(
        textStyle: base.bodyLarge?.copyWith(
          color: color,
          fontSize: size,
          fontWeight: weight,
          height: 1.4,
        ),
      );
    }

    const dark = SaharaColors.neutral;
    const muted = SaharaColors.neutralMuted;

    return TextTheme(
      // Headlines - SAHARA branding
      displayLarge: heading(SaharaColors.primary, size: 56, weight: FontWeight.w900),
      displayMedium: heading(SaharaColors.primary, size: 44, weight: FontWeight.w800),
      displaySmall: heading(SaharaColors.neutral, size: 36, weight: FontWeight.w800),

      // Major section headers
      headlineLarge: heading(SaharaColors.primary, size: 34, weight: FontWeight.w800),
      headlineMedium: heading(SaharaColors.primary, size: 30, weight: FontWeight.w800),
      headlineSmall: heading(SaharaColors.neutral, size: 24, weight: FontWeight.w700),

      // Section sub-headers
      titleLarge: heading(dark, size: 24, weight: FontWeight.w700),
      titleMedium: heading(dark, size: 20, weight: FontWeight.w700),
      titleSmall: heading(muted, size: 18, weight: FontWeight.w600),

      // Body text - large and readable
      bodyLarge: body(dark, size: 20, weight: FontWeight.w400),
      bodyMedium: body(dark, size: 18, weight: FontWeight.w400),
      bodySmall: body(muted, size: 16, weight: FontWeight.w400),

      // Labels - for buttons, tags
      labelLarge: body(SaharaColors.surface, size: 22, weight: FontWeight.w700),
      labelMedium: body(dark, size: 18, weight: FontWeight.w600),
      labelSmall: body(muted, size: 16, weight: FontWeight.w500),
    );
  }
}
