import 'package:flutter/material.dart';

import 'app_sizes.dart';

class AppStyles {
  String get fontFamily {
    return "Cairo";
  }

  TextStyle get smallText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.smallFont,
      fontWeight: AppWeight.w400);

  TextStyle get smallBoldText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.smallFont,
      fontWeight: AppWeight.w700);
  TextStyle get extraSmallBoldText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.extraSmallFont,
      fontWeight: AppWeight.w700);
  TextStyle get regularText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.regularFont,
      fontWeight: AppWeight.w400);

  TextStyle get regularBoldText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.regularFont,
      fontWeight: AppWeight.w700);

  TextStyle get mediumText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.mediumFont,
      fontWeight: AppWeight.w500);

  TextStyle get mediumBoldText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.mediumFont,
      fontWeight: AppWeight.w700);

  TextStyle get largeText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.largeFont,
      fontWeight: AppWeight.w400);

  TextStyle get largeBoldText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.largeFont,
      fontWeight: AppWeight.w600);

  TextStyle get extraLargeText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.extraLargeFont,
      fontWeight: AppWeight.w700);

  TextStyle get superLargeText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.superLargeFont,
      fontWeight: AppWeight.w700);

  TextStyle get bigText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.bigFont,
      fontWeight: AppWeight.w800);

  TextStyle get xBigText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.xBigFont,
      fontWeight: AppWeight.w800);

  TextStyle get xxBigText => TextStyle(
      fontFamily: fontFamily,
      fontSize: AppSizes.instance.xxBigFont,
      fontWeight: AppWeight.w800);

  static AppStyles? _instance;

  AppStyles._();

  static AppStyles get instance {
    _instance ??= AppStyles._();
    return _instance!;
  }
}

class AppWeight {
  static FontWeight get w300 => FontWeight.w300;

  static FontWeight get w400 => FontWeight.w400;

  static FontWeight get w500 => FontWeight.w500;

  static FontWeight get w600 => FontWeight.w600;

  static FontWeight get w700 => FontWeight.w700;

  static FontWeight get w800 => FontWeight.w800;
}
