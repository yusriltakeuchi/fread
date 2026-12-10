import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';

/// Space Grotesk for interface structure, Ubuntu for UI prose,
/// Space Mono for telemetry and Literata for long reads.
abstract final class AppTypography {
  const AppTypography._();

  static const String displayFamily = 'SpaceGrotesk';
  static const String bodyFamily = 'Ubuntu';
  static const String monoFamily = 'SpaceMono';
  static const String serifFamily = 'Literata';

  static const TextStyle display = TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w700,
    fontSize: 30,
    height: 1.12,
    letterSpacing: -0.6,
    color: AppColors.textPrimary,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w600,
    fontSize: 23,
    height: 1.18,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle title = TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w600,
    fontSize: 17,
    height: 1.28,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w500,
    fontSize: 14.5,
    height: 1.35,
    color: AppColors.textSecondary,
  );

  static const TextStyle label = TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w500,
    fontSize: 13.5,
    height: 1.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: 14,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: 13,
    height: 1.45,
    color: AppColors.textSecondary,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: 11.5,
    height: 1.35,
    color: AppColors.textSecondary,
  );

  static const TextStyle mono = TextStyle(
    fontFamily: monoFamily,
    fontWeight: FontWeight.w400,
    fontSize: 11.5,
    height: 1.3,
    color: AppColors.textTertiary,
  );

  static const TextStyle monoSmall = TextStyle(
    fontFamily: monoFamily,
    fontWeight: FontWeight.w400,
    fontSize: 10.5,
    height: 1.25,
    letterSpacing: 0.4,
    color: AppColors.textTertiary,
  );

  static TextTheme get textTheme => const TextTheme(
    displayLarge: display,
    displayMedium: display,
    displaySmall: display,
    headlineLarge: headline,
    headlineMedium: headline,
    headlineSmall: headline,
    titleLarge: title,
    titleMedium: title,
    titleSmall: label,
    bodyLarge: body,
    bodyMedium: body,
    bodySmall: caption,
    labelLarge: label,
    labelMedium: mono,
    labelSmall: monoSmall,
  );
}
