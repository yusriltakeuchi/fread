import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

export 'package:flutter_screenutil/flutter_screenutil.dart';

/// Responsive spacing helper mirroring the design system grid.
abstract final class Space {
  const Space._();

  static SizedBox w(double width) => SizedBox(width: AppSetting.setWidth(width));

  static SizedBox h(double height) =>
      SizedBox(height: AppSetting.setHeight(height));
}

/// Centralized responsive screen & device metrics backed by [ScreenUtil].
abstract final class AppSetting {
  const AppSetting._();

  static double get deviceWidth => ScreenUtil().screenWidth;
  static double get deviceHeight => ScreenUtil().screenHeight;

  static bool isLargePhone(BuildContext context) =>
      MediaQuery.sizeOf(context).width > 600;
  static bool isNormalPhone(BuildContext context) =>
      MediaQuery.sizeOf(context).width > 400 &&
      MediaQuery.sizeOf(context).width <= 600;
  static bool isSmallPhone(BuildContext context) =>
      MediaQuery.sizeOf(context).width <= 400;

  static bool isNormalToBig(BuildContext context) =>
      MediaQuery.sizeOf(context).height > 800 &&
      MediaQuery.sizeOf(context).height < 1200;
  static bool isNormalPhoneHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height > 750 &&
      MediaQuery.sizeOf(context).height <= 950;
  static bool isSmallPhoneHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height <= 750;
  static bool isReallySmallPhoneHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height < 600;
  static bool isBigPhoneHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height > 950;

  static bool get isTablet => ScreenUtil().screenWidth > 600;
  static bool get isMobile => ScreenUtil().screenWidth <= 600;

  static double setWidth(double width) => ScreenUtil().setWidth(width);
  static double setHeight(double height) => ScreenUtil().setHeight(height);
  static double setFontSize(double size) => size.sp;
  static double setRadius(double radius) => radius.r;
}
