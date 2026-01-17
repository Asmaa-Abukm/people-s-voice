import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../color_scheme/app_color_scheme.dart';
import '../theme_manager/theme_manager.dart';
import '../../resource/sizes/app_sizes.dart';

/// Extension for accessing theme colors from BuildContext
extension AppThemeExtension on BuildContext {
  /// Get current color scheme (listens to changes)
  AppColorScheme get colors {
    final themeManager = Provider.of<ThemeManager>(this, listen: true);
    return themeManager.colorScheme;
  }

  /// Get current color scheme without listening (for use in callbacks/event handlers)
  AppColorScheme get colorsWithoutListen {
    final themeManager = Provider.of<ThemeManager>(this, listen: false);
    return themeManager.colorScheme;
  }

  /// Get theme manager (listens to changes)
  ThemeManager get themeManager {
    return Provider.of<ThemeManager>(this, listen: true);
  }

  /// Check if dark mode is active (listens to changes)
  bool get isDarkMode {
    final themeManager = Provider.of<ThemeManager>(this, listen: true);
    return themeManager.isDarkMode;
  }

  // ==================== Quick Color Access ====================
  
  /// Primary color
  Color get primary => colors.primary;

  /// Secondary color
  Color get secondary => colors.secondary;

  /// Background color
  Color get background => colors.background;

  /// Surface color
  Color get surface => colors.surface;

  /// Text primary color
  Color get textPrimary => colors.textPrimary;

  /// Text secondary color
  Color get textSecondary => colors.textSecondary;

  /// Text tertiary color
  Color get textTertiary => colors.textTertiary;

  /// Card background color
  Color get cardBackground => colors.cardBackground;

  /// AppBar background color
  Color get appBarBackground => colors.appBarBackground;

  /// Error color
  Color get error => colors.error;

  /// Error color (without listening, for use in callbacks)
  Color get errorWithoutListen => colorsWithoutListen.error;

  /// Success color
  Color get success => colors.success;

  /// Success color (without listening, for use in callbacks)
  Color get successWithoutListen => colorsWithoutListen.success;

  /// Warning color
  Color get warning => colors.warning;

  /// Info color
  Color get info => colors.info;

  /// Border color
  Color get border => colors.border;

  /// Divider color
  Color get divider => colors.divider;

  /// White color
  Color get white => colors.white;

  /// Black color
  Color get black => colors.black;

  /// Grey color
  Color get grey => colors.grey;

  /// Grey light color
  Color get greyLight => colors.greyLight;

  /// Text inverse color
  Color get textInverse => colors.textInverse;

  /// Surface variant color
  Color get surfaceVariant => colors.surfaceVariant;

  /// Shadow color
  Color get shadowColor => colors.shadowColor;

  /// Overlay color
  Color get overlay => colors.overlay;

  /// On primary color
  Color get onPrimary => colors.onPrimary;

  /// On secondary color
  Color get onSecondary => colors.onSecondary;

  /// On surface color
  Color get onSurface => colors.onSurface;

  /// On background color
  Color get onBackground => colors.onBackground;

  /// Button primary color (alias for primary)
  Color get buttonPrimary => colors.primary;

  /// Button primary text color (alias for onPrimary)
  Color get buttonPrimaryText => colors.onPrimary;

  /// Button secondary color (alias for surfaceVariant)
  Color get buttonSecondary => colors.surfaceVariant;

  /// Button secondary text color (alias for textPrimary)
  Color get buttonSecondaryText => colors.textPrimary;

  /// Input fill color (alias for inputBackground)
  Color get inputFillColor => colors.inputBackground;

  /// Input background color
  Color get inputBackground => colors.inputBackground;

  /// Input hint color
  Color get inputHint => colors.inputHint;

  /// Bottom navigation background color
  Color get bottomNavBackground => colors.bottomNavBackground;

  /// Border color (alias for border)
  Color get borderColor => colors.border;

  /// Icon disabled color (alias for textDisabled)
  Color get iconDisabled => colors.textDisabled;

  // ==================== Legacy Support ====================
  
  /// Gold color
  Color get gold => colors.gold;

  /// Blue3 color
  Color get blue3 => colors.blue3;

  /// Pink color
  Color get pink => colors.pink;

  /// Red2 color
  Color get red2 => colors.red2;

  /// Green text color
  Color get greenText => colors.greenText;

  /// Off green color
  Color get offGreen => colors.offGreen;

  /// Grey border color
  Color get greyBorder => colors.greyBorder;

  /// Lighter off white color
  Color get lighterOffWhite => colors.lighterOffWhite;

  /// Yellow color
  Color get yellow => colors.yellow;

  /// Orange color
  Color get orange => colors.orange;

  /// Off white color
  Color get offWhite => colors.offWhite;

  /// Red color
  Color get red => colors.error;
}

/// Extension for common decorations
extension AppDecorationExtension on BuildContext {
  /// Card decoration with theme colors
  BoxDecoration get cardDecoration => BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withOpacity(isDarkMode ? 0.3 : 0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      );

  /// Elevated card decoration
  BoxDecoration get elevatedCardDecoration => BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(AppSizes.instance.largeRadius),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withOpacity(isDarkMode ? 0.4 : 0.15),
            spreadRadius: 3,
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      );

  /// Bottom navigation decoration
  BoxDecoration get bottomNavigationDecoration => BoxDecoration(
        color: colors.bottomNavBackground,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.instance.bottomNavRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColor.withOpacity(isDarkMode ? 0.4 : 0.3),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      );

  /// Input decoration background
  BoxDecoration get inputDecoration => BoxDecoration(
        color: colors.inputBackground,
        borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
        border: Border.all(
          color: colors.inputBorder,
          width: 1,
        ),
      );

  /// Input decoration focused
  BoxDecoration get inputDecorationFocused => BoxDecoration(
        color: colors.inputBackground,
        borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
        border: Border.all(
          color: colors.inputBorderFocused,
          width: 2,
        ),
      );

  /// Primary button decoration
  BoxDecoration primaryButtonDecoration({double? radius}) => BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(radius ?? AppSizes.instance.mediumRadius),
      );

  /// Outlined button decoration
  BoxDecoration outlinedButtonDecoration({double? radius, Color? borderColor}) =>
      BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius ?? AppSizes.instance.mediumRadius),
        border: Border.all(
          color: borderColor ?? colors.primary,
          width: 1,
        ),
      );

  /// Surface decoration
  BoxDecoration surfaceDecoration({double? radius}) => BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(radius ?? AppSizes.instance.mediumRadius),
      );

  /// Divider decoration
  BoxDecoration dividerDecoration({double? height}) => BoxDecoration(
        color: colors.divider,
      );
}

/// Extension for text styles with theme colors
extension AppTextStyleExtension on BuildContext {
  /// Primary text style
  TextStyle get primaryTextStyle => TextStyle(
        color: colors.textPrimary,
        fontFamily: 'Cairo',
      );

  /// Secondary text style
  TextStyle get secondaryTextStyle => TextStyle(
        color: colors.textSecondary,
        fontFamily: 'Cairo',
      );

  /// Tertiary text style
  TextStyle get tertiaryTextStyle => TextStyle(
        color: colors.textTertiary,
        fontFamily: 'Cairo',
      );

  /// Disabled text style
  TextStyle get disabledTextStyle => TextStyle(
        color: colors.textDisabled,
        fontFamily: 'Cairo',
      );

  /// Error text style
  TextStyle get errorTextStyle => TextStyle(
        color: colors.error,
        fontFamily: 'Cairo',
      );

  /// Success text style
  TextStyle get successTextStyle => TextStyle(
        color: colors.success,
        fontFamily: 'Cairo',
      );

  /// Warning text style
  TextStyle get warningTextStyle => TextStyle(
        color: colors.warning,
        fontFamily: 'Cairo',
      );

  /// Info text style
  TextStyle get infoTextStyle => TextStyle(
        color: colors.info,
        fontFamily: 'Cairo',
      );
}
