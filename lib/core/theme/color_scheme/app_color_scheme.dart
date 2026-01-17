import 'package:flutter/material.dart';

/// Abstract base class for app color schemes
/// Defines all color properties that must be implemented by light and dark themes
abstract class AppColorScheme {
  // ==================== Semantic Colors ====================
  /// Main background color for screens
  Color get background;

  /// Surface color for cards and elevated elements
  Color get surface;

  /// Variant surface color for secondary elements
  Color get surfaceVariant;

  /// Elevated surface color (for dialogs, bottom sheets)
  Color get surfaceElevated;

  // ==================== Text Colors ====================
  /// Primary text color (highest contrast)
  Color get textPrimary;

  /// Secondary text color (medium contrast)
  Color get textSecondary;

  /// Tertiary text color (low contrast, less important)
  Color get textTertiary;

  /// Disabled text color
  Color get textDisabled;

  /// Inverse text color (for text on colored backgrounds)
  Color get textInverse;

  // ==================== Brand Colors ====================
  /// Primary brand color
  Color get primary;

  /// Primary color variant
  Color get primaryVariant;

  /// Secondary brand color
  Color get secondary;

  /// Secondary color variant
  Color get secondaryVariant;

  // ==================== State Colors ====================
  /// Success state color
  Color get success;

  /// Warning state color
  Color get warning;

  /// Error state color
  Color get error;

  /// Info state color
  Color get info;

  // ==================== Interactive Colors ====================
  /// Color for text/icons on primary background
  Color get onPrimary;

  /// Color for text/icons on secondary background
  Color get onSecondary;

  /// Color for text/icons on surface
  Color get onSurface;

  /// Color for text/icons on background
  Color get onBackground;

  /// Color for text/icons on error background
  Color get onError;

  /// Color for text/icons on success background
  Color get onSuccess;

  /// Color for text/icons on warning background
  Color get onWarning;

  // ==================== Border & Divider ====================
  /// Border color
  Color get border;

  /// Divider color
  Color get divider;

  /// Border color for focused elements
  Color get borderFocused;

  /// Border color for disabled elements
  Color get borderDisabled;

  // ==================== Special Colors ====================
  /// Card background color
  Color get cardBackground;

  /// AppBar background color
  Color get appBarBackground;

  /// Bottom navigation background color
  Color get bottomNavBackground;

  /// Dialog background color
  Color get dialogBackground;

  /// Bottom sheet background color
  Color get bottomSheetBackground;

  // ==================== Shadow & Overlay ====================
  /// Shadow color
  Color get shadowColor;

  /// Overlay color (for modals, loading)
  Color get overlay;

  /// Dark overlay color
  Color get overlayDark;

  /// Light overlay color
  Color get overlayLight;

  // ==================== Input & Form ====================
  /// Input field background color
  Color get inputBackground;

  /// Input field border color
  Color get inputBorder;

  /// Input field focused border color
  Color get inputBorderFocused;

  /// Input field error border color
  Color get inputBorderError;

  /// Input hint text color
  Color get inputHint;

  // ==================== Additional Colors ====================
  /// Grey color
  Color get grey;

  /// Light grey color
  Color get greyLight;

  /// Dark grey color
  Color get greyDark;

  /// Off white color
  Color get offWhite;

  /// Off black color
  Color get offBlack;

  /// White color (may vary in dark mode)
  Color get white;

  /// Black color (may vary in dark mode)
  Color get black;

  // ==================== Legacy Support ====================
  /// Gold color
  Color get gold;

  /// Blue3 color
  Color get blue3;

  /// Pink color
  Color get pink;

  /// Red2 color
  Color get red2;

  /// Green text color
  Color get greenText;

  /// Off green color
  Color get offGreen;

  /// Grey border color
  Color get greyBorder;

  /// Lighter off white color
  Color get lighterOffWhite;

  /// Yellow color
  Color get yellow;

  /// Orange color
  Color get orange;
}
