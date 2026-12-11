import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_setting.dart';

/// Space Grotesk for interface structure, Ubuntu for UI prose,
/// Space Mono for telemetry and Literata for long reads.
///
/// Responsive font scaling backed by `flutter_screenutil`.
abstract final class AppTypography {
  const AppTypography._();

  static const String displayFamily = 'SpaceGrotesk';
  static const String bodyFamily = 'Ubuntu';
  static const String monoFamily = 'SpaceMono';
  static const String serifFamily = 'Literata';

  static TextStyle get display => TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w700,
    fontSize: AppSetting.setFontSize(30),
    height: 1.12,
    letterSpacing: -0.6,
    color: AppColors.textPrimary,
  );

  static TextStyle get headline => TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w600,
    fontSize: AppSetting.setFontSize(23),
    height: 1.18,
    letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );

  static TextStyle get title => TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w600,
    fontSize: AppSetting.setFontSize(17),
    height: 1.28,
    letterSpacing: -0.1,
    color: AppColors.textPrimary,
  );

  static TextStyle get subtitle => TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w500,
    fontSize: AppSetting.setFontSize(14.5),
    height: 1.35,
    color: AppColors.textSecondary,
  );

  static TextStyle get label => TextStyle(
    fontFamily: displayFamily,
    fontWeight: FontWeight.w500,
    fontSize: AppSetting.setFontSize(13.5),
    height: 1.2,
    color: AppColors.textPrimary,
  );

  static TextStyle get body => TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: AppSetting.setFontSize(14),
    height: 1.5,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodySecondary => TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: AppSetting.setFontSize(13),
    height: 1.45,
    color: AppColors.textSecondary,
  );

  static TextStyle get caption => TextStyle(
    fontFamily: bodyFamily,
    fontWeight: FontWeight.w400,
    fontSize: AppSetting.setFontSize(11.5),
    height: 1.35,
    color: AppColors.textSecondary,
  );

  static TextStyle get mono => TextStyle(
    fontFamily: monoFamily,
    fontWeight: FontWeight.w400,
    fontSize: AppSetting.setFontSize(11.5),
    height: 1.3,
    color: AppColors.textTertiary,
  );

  static TextStyle get monoSmall => TextStyle(
    fontFamily: monoFamily,
    fontWeight: FontWeight.w400,
    fontSize: AppSetting.setFontSize(10.5),
    height: 1.25,
    letterSpacing: 0.4,
    color: AppColors.textTertiary,
  );

  static TextTheme get textTheme => TextTheme(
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
