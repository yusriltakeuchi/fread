import 'package:flutter/material.dart';

/// Carbon-olive quiet surfaces, electric lime accents.
abstract final class AppColors {
  const AppColors._();

  // Surfaces
  static const Color background = Color(0xFF0C0E0C);
  static const Color backgroundSecondary = Color(0xFF121412);
  static const Color surface = Color(0xFF121412);
  static const Color surfaceSecondary = Color(0xFF121412);
  static const Color surfaceContainer = Color(0xFF1E201E);
  static const Color surfaceElevated = Color(0xFF1E201E);
  static const Color surfaceBright = Color(0xFF383A37);

  // Accents
  static const Color primary = Color(0xFFCCFF80);
  static const Color primaryContainer = Color(0xFFA3E635);
  static const Color primaryPressed = Color(0xFF8FCC29);
  static const Color primaryText = Color(0xFFCCFF80);
  static const Color primarySurface = Color(0xFF1E201E);
  static const Color secondary = Color(0xFFFFB95F);
  static const Color secondaryContainer = Color(0xFFEE9800);
  static const Color tertiary = Color(0xFFE7B6F3);

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color info = Color(0xFF7DD3FC);

  // Text & border
  static const Color textPrimary = Color(0xFFE3E3DF);
  static const Color textSecondary = Color(0xFF9CA196);
  static const Color textTertiary = Color(0xFF8C947C);
  static const Color textOnPrimary = Color(0xFF0C0E0C);
  static const Color outline = Color(0xFF8C947C);
  static const Color border = Color(0xFF242822);
  static const Color borderStrong = Color(0xFF383A37);
  static const Color divider = Color(0xFF1E201E);

  // Overlay (viewer/images only)
  static const Color scrim = Color(0xCC000000);
  static const Color overlayPill = Color(0xB30C0E0C);

  // Brand paper
  static const Color paper = Color(0xFFE9EDE4);
  static const Color paperText = Color(0xFF4D7C0F);
}
