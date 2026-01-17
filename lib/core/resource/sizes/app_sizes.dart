
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/resource/sizes/responsive.dart';

import '../../managers/route/navigator_manager.dart';


class AppSizes {

  /// Fonts
  double get spText {
    return Responsive.isMobile(AppNavigator.instance.context)?1.sp: 1.sp/2;
  }
  double get extraSmallFont => 8.0 * spText;
  double get smallFont => 10.0 * spText;
  double get regularFont => 12.0 * spText;
  double get mediumFont => 14.0 * spText;
  double get largeFont => 18.0 * spText;
  double get extraLargeFont => 22.0 * spText;
  double get superLargeFont => 28.0 * spText;
  double get bigFont => 36.0 * spText;
  double get xBigFont => 48.0 * spText;
  double get xxBigFont => 60.0 * spText;
  double get biggerLargeFont => 72.0 * spText;


  /// Radius
  double get tinyRadius => 2.r;
  double get smallRadius => 6.r;
  double get mediumRadius => 12.r;
  double get largeRadius => 16.r;
  double get extraLargeRadius => 20.r;
  double get superLargeRadius => 24.r;

  /// Icons
  double get smallIcon => 14.r;
  double get mediumIcon => 18.r;
  double get largeIcon => 24.r;
  double get extraLargeIcon => 30.r;
  double get superLargeIcon => 36.r;

  /// Cards
  double get cardRadius => 8.r;         // Standard card radius
  double get elevatedCardRadius => 12.r; // Elevated card with larger radius
  int get cardElevation => 4;           // Standard elevation for card shadows

  /// Bottom Navigation
  double get bottomNavRadius => 20.r;   // Rounded bottom navigation bar

  /// Padding
  double get tinyPadding => 4.w;        // Tiny padding for elements
  double get smallPadding => 8.w;       // Small padding for content spacing
  double get mediumPadding => 12.w;     // Regular padding for general elements
  double get largePadding => 16.w;      // Larger padding for content separation
  double get extraLargePadding => 20.w; // Extra large padding for wide spacing
  double get superLargePadding => 24.w; // Super large padding for more separation

  /// Border
  double get thinBorder => 1.0.w;       // Thin border for subtle effects
  double get mediumBorder => 2.0.w;     // Medium border for standard elements
  double get thickBorder => 4.0.w;      // Thick border for more emphasis
  double get extraThickBorder => 6.0.w; // Extra thick border for prominent sections

  /// Margins
  double get tinyMargin => 4.w;         // Small margin for subtle spacing
  double get smallMargin => 8.w;        // Regular margin for content separation
  double get mediumMargin => 12.w;      // Medium margin for larger spacing
  double get largeMargin => 16.w;       // Larger margin for prominent separation
  double get extraLargeMargin => 20.w;
  double get xExtraLargeMargin => 25.w;
  // Extra large margin for significant spacing

  static AppSizes? _instance;

  AppSizes._();

  static AppSizes get instance {
    _instance ??= AppSizes._();
    return _instance!;
  }
}
