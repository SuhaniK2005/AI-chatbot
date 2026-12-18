import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';
import 'typography.dart';

/// Global app theme. Senior-friendly: high contrast, large type,
/// generous tap targets, calm color palette.
class SaharaTheme {
  const SaharaTheme._();

  static ThemeData light({double textScaleFactor = 1}) {
    final textTheme = SaharaTypography.buildTextTheme(Brightness.light)
        .apply(fontSizeFactor: textScaleFactor);
    final base = ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: SaharaColors.primary,
        onPrimary: SaharaColors.surface,
        primaryContainer: SaharaColors.primarySoft,
        onPrimaryContainer: SaharaColors.primaryDark,
        secondary: SaharaColors.secondary,
        onSecondary: SaharaColors.surface,
        tertiary: SaharaColors.tertiary,
        onTertiary: SaharaColors.surface,
        surface: SaharaColors.surface,
        onSurface: SaharaColors.neutral,
        error: SaharaColors.tertiary,
        onError: SaharaColors.surface,
        outline: SaharaColors.border,
      ),
      scaffoldBackgroundColor: SaharaColors.background,
    );

    return base.copyWith(
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: SaharaColors.background,
        foregroundColor: SaharaColors.neutral,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SaharaColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
        hintStyle: textTheme.bodyLarge?.copyWith(
              color: SaharaColors.neutralSoft,
            ),
        labelStyle: textTheme.titleMedium,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SaharaColors.border, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SaharaColors.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SaharaColors.primary, width: 2.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: SaharaColors.tertiary, width: 2),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: SaharaColors.primary,
          foregroundColor: SaharaColors.surface,
          minimumSize: const Size(double.infinity, 64),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: SaharaColors.primary,
          minimumSize: const Size(double.infinity, 64),
          side: const BorderSide(color: SaharaColors.primary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
                color: SaharaColors.primary,
              ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: SaharaColors.primary,
          minimumSize: const Size(64, 56),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: textTheme.titleMedium?.copyWith(
                color: SaharaColors.primary,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}
