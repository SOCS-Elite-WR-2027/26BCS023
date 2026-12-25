import 'package:flutter/material.dart';

/// Brand and semantic color tokens for DocuSimplify.
///
/// Designed around a calm editorial-teal palette paired with warm alabaster
/// surfaces (light) and obsidian-pine surfaces (dark) to avoid default
/// Material blue styling.
class AppColors {
  AppColors._();

  // Brand & Accent (Light)
  static const Color lightPrimary = Color(0xFF0F5C5C);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFD2ECE8);
  static const Color lightOnPrimaryContainer = Color(0xFF073333);

  static const Color lightSecondary = Color(0xFFC86D3B);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFFBE6DA);
  static const Color lightOnSecondaryContainer = Color(0xFF5A2A10);

  // Surfaces & Neutrals (Light)
  static const Color lightBackground = Color(0xFFF6F7F4);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFEAF1EF);
  static const Color lightTextPrimary = Color(0xFF14201F);
  static const Color lightTextSecondary = Color(0xFF556664);
  static const Color lightBorder = Color(0xFFDCE4E1);

  // Brand & Accent (Dark)
  static const Color darkPrimary = Color(0xFF5AC4B8);
  static const Color darkOnPrimary = Color(0xFF062C29);
  static const Color darkPrimaryContainer = Color(0xFF154743);
  static const Color darkOnPrimaryContainer = Color(0xFFC8F2EC);

  static const Color darkSecondary = Color(0xFFE89668);
  static const Color darkOnSecondary = Color(0xFF3E1B08);
  static const Color darkSecondaryContainer = Color(0xFF54301D);
  static const Color darkOnSecondaryContainer = Color(0xFFFFDFCD);

  // Surfaces & Neutrals (Dark)
  static const Color darkBackground = Color(0xFF0E1514);
  static const Color darkSurface = Color(0xFF15201E);
  static const Color darkSurfaceMuted = Color(0xFF1D2B29);
  static const Color darkTextPrimary = Color(0xFFECF3F1);
  static const Color darkTextSecondary = Color(0xFF98ACA8);
  static const Color darkBorder = Color(0xFF253734);

  // Semantic colors
  static const Color success = Color(0xFF2E7D5B);
  static const Color warning = Color(0xFFD48806);
  static const Color errorLight = Color(0xFFB83232);
  static const Color errorDark = Color(0xFFF28B82);
  static const Color info = Color(0xFF2F6F9F);
}
