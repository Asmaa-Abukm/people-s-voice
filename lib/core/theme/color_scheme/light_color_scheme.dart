import 'package:flutter/material.dart';
import 'app_color_scheme.dart';

/// Light theme color scheme implementation
class LightColorScheme implements AppColorScheme {
  // ==================== Semantic Colors ====================
  @override
  Color get background => const Color(0xFFF4F7FF);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get surfaceVariant => const Color(0xFFFAFAFA);

  @override
  Color get surfaceElevated => const Color(0xFFFFFFFF);

  // ==================== Text Colors ====================
  @override
  Color get textPrimary => const Color(0xFF111111);

  @override
  Color get textSecondary => const Color(0xFF212121);

  @override
  Color get textTertiary => const Color(0xFF7C808D);

  @override
  Color get textDisabled => const Color(0xFF979797);

  @override
  Color get textInverse => const Color(0xFFFFFFFF);

  // ==================== Brand Colors ====================
  @override
  Color get primary => const Color(0xFF1E3A8A);

  @override
  Color get primaryVariant => const Color(0xFF2838DD);

  @override
  Color get secondary => const Color(0xFF2838DD);

  @override
  Color get secondaryVariant => const Color(0xFF1E3A8A);

  // ==================== State Colors ====================
  @override
  Color get success => const Color(0xFF47BD4F);

  @override
  Color get warning => const Color(0xFFF4CA1C);

  @override
  Color get error => const Color(0xFFFF5C5C);

  @override
  Color get info => const Color(0xFF4790BD);

  // ==================== Interactive Colors ====================
  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get onSecondary => const Color(0xFFFFFFFF);

  @override
  Color get onSurface => const Color(0xFF111111);

  @override
  Color get onBackground => const Color(0xFF111111);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get onSuccess => const Color(0xFFFFFFFF);

  @override
  Color get onWarning => const Color(0xFF111111);

  // ==================== Border & Divider ====================
  @override
  Color get border => const Color(0xFFE1E2E9);

  @override
  Color get divider => const Color(0xFFE1E2E9);

  @override
  Color get borderFocused => const Color(0xFF1E3A8A);

  @override
  Color get borderDisabled => const Color(0xFFD9D9D9);

  // ==================== Special Colors ====================
  @override
  Color get cardBackground => const Color(0xFFFFFFFF);

  @override
  Color get appBarBackground => const Color(0xFFF4F7FF);

  @override
  Color get bottomNavBackground => const Color(0xFFFFFFFF);

  @override
  Color get dialogBackground => const Color(0xFFFFFFFF);

  @override
  Color get bottomSheetBackground => const Color(0xFFFFFFFF);

  // ==================== Shadow & Overlay ====================
  @override
  Color get shadowColor => const Color(0xFF000000);

  @override
  Color get overlay => const Color(0x80000000);

  @override
  Color get overlayDark => const Color(0xCC000000);

  @override
  Color get overlayLight => const Color(0x40000000);

  // ==================== Input & Form ====================
  @override
  Color get inputBackground => const Color(0xFFFFFFFF);

  @override
  Color get inputBorder => const Color(0xFFE1E2E9);

  @override
  Color get inputBorderFocused => const Color(0xFF1E3A8A);

  @override
  Color get inputBorderError => const Color(0xFFFF5C5C);

  @override
  Color get inputHint => const Color(0xFF7C808D);

  // ==================== Additional Colors ====================
  @override
  Color get grey => const Color(0xFF7C808D);

  @override
  Color get greyLight => const Color(0xFFE1E2E9);

  @override
  Color get greyDark => const Color(0xFF979797);

  @override
  Color get offWhite => const Color(0xFFEFEFEF);

  @override
  Color get offBlack => const Color(0xFF111111);

  @override
  Color get white => const Color(0xFFFFFFFF);

  @override
  Color get black => const Color(0xFF111111);

  // ==================== Legacy Support ====================
  @override
  Color get gold => const Color(0xFFBD9C47);

  @override
  Color get blue3 => const Color(0xFF4790BD);

  @override
  Color get pink => const Color(0xFFF33660);

  @override
  Color get red2 => const Color(0xFFBD4747);

  @override
  Color get greenText => const Color(0xFF19C0A2);

  @override
  Color get offGreen => const Color(0xFFD9D9D9);

  @override
  Color get greyBorder => const Color(0xFFE1E2E9);

  @override
  Color get lighterOffWhite => const Color(0xFFFAFAFA);

  @override
  Color get yellow => const Color(0xFFF4CA1C);

  @override
  Color get orange => const Color(0xFFF3BB23);
}
