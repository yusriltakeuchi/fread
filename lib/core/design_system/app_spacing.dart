import 'package:flutter/material.dart';
import 'package:fread/core/design_system/app_setting.dart';

export 'package:fread/core/design_system/app_setting.dart';

/// Fread Design System — 4-Point Responsive Spacing Grid.
abstract final class AppSpacing {
  const AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double screenHorizontal = 16;
  static const double sectionGap = 20;
  static const double componentGap = 12;

  // Responsive width scalers
  static double get xxsW => AppSetting.setWidth(xxs);
  static double get xsW => AppSetting.setWidth(xs);
  static double get smW => AppSetting.setWidth(sm);
  static double get mdW => AppSetting.setWidth(md);
  static double get lgW => AppSetting.setWidth(lg);
  static double get xlW => AppSetting.setWidth(xl);
  static double get xxlW => AppSetting.setWidth(xxl);
  static double get xxxlW => AppSetting.setWidth(xxxl);
  static double get screenHorizontalW => AppSetting.setWidth(screenHorizontal);

  // Responsive height scalers
  static double get xxsH => AppSetting.setHeight(xxs);
  static double get xsH => AppSetting.setHeight(xs);
  static double get smH => AppSetting.setHeight(sm);
  static double get mdH => AppSetting.setHeight(md);
  static double get lgH => AppSetting.setHeight(lg);
  static double get xlH => AppSetting.setHeight(xl);
  static double get xxlH => AppSetting.setHeight(xxl);
  static double get xxxlH => AppSetting.setHeight(xxxl);
  static double get sectionGapH => AppSetting.setHeight(sectionGap);
  static double get componentGapH => AppSetting.setHeight(componentGap);

  // Responsive EdgeInsets helpers
  static EdgeInsets get screenPadding =>
      EdgeInsets.symmetric(horizontal: screenHorizontalW);

  static EdgeInsets get screenPaddingAll => EdgeInsets.symmetric(
    horizontal: screenHorizontalW,
    vertical: mdH,
  );

  static EdgeInsets get cardPadding => EdgeInsets.all(mdW);

  static EdgeInsets get sectionPadding => EdgeInsets.symmetric(
    horizontal: screenHorizontalW,
    vertical: sectionGapH,
  );
}

/// Fread Design System — Responsive Corner Radius Tokens.
abstract final class AppRadius {
  const AppRadius._();

  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 14;
  static const double xl = 16;
  static const double pill = 999;

  static BorderRadius get xsRadius =>
      BorderRadius.circular(AppSetting.setRadius(xs));
  static BorderRadius get smallRadius =>
      BorderRadius.circular(AppSetting.setRadius(sm));
  static BorderRadius get mediumRadius =>
      BorderRadius.circular(AppSetting.setRadius(md));
  static BorderRadius get largeRadius =>
      BorderRadius.circular(AppSetting.setRadius(lg));
  static BorderRadius get xlRadius =>
      BorderRadius.circular(AppSetting.setRadius(xl));
  static BorderRadius get pillRadius => BorderRadius.circular(pill);
}

abstract final class AppDurations {
  const AppDurations._();

  static const Duration fast = Duration(milliseconds: 160);
  static const Duration normal = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 250);
}

abstract final class AppShadows {
  const AppShadows._();

  static List<BoxShadow> get elevated => [
    BoxShadow(
      color: const Color(0x59000000),
      blurRadius: AppSetting.setRadius(24),
      offset: Offset(0, AppSetting.setHeight(8)),
    ),
  ];
}
