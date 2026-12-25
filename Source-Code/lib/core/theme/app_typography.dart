import 'package:flutter/material.dart';

/// Offline-safe, high-readability typographic scale for DocuSimplify.
class AppTypography {
  AppTypography._();

  static const String _fontFamilyFallback = 'sans-serif';

  static TextTheme buildTextTheme({
    required Color primaryColor,
    required Color secondaryColor,
  }) {
    const fallback = [_fontFamilyFallback];
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.18,
        letterSpacing: -0.6,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.24,
        letterSpacing: -0.4,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.28,
        letterSpacing: -0.25,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.32,
        letterSpacing: -0.15,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.38,
        letterSpacing: 0.0,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
        letterSpacing: 0.1,
        color: secondaryColor,
        fontFamilyFallback: fallback,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.52,
        letterSpacing: 0.1,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        letterSpacing: 0.1,
        color: secondaryColor,
        fontFamilyFallback: fallback,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.42,
        letterSpacing: 0.2,
        color: secondaryColor,
        fontFamilyFallback: fallback,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.15,
        color: primaryColor,
        fontFamilyFallback: fallback,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: 0.3,
        color: secondaryColor,
        fontFamilyFallback: fallback,
      ),
    );
  }
}
