import 'package:flutter/material.dart';
import 'app_color_scheme.dart';

/// Dark theme color scheme implementation
/// Uses modern dark colors: 0F172A (background), 1E293B (surface), 324154 (surfaceVariant)
class DarkColorScheme implements AppColorScheme {
  // ==================== Semantic Colors ====================
  @override
  Color get background => const Color(0xFF0F172A); // Slate 900 - Darkest

  @override
  Color get surface => const Color(0xFF1E293B); // Slate 800 - Dark

  @override
  Color get surfaceVariant => const Color(0xFF324154); // Slate 700 - Medium Dark

  @override
  Color get surfaceElevated => const Color(0xFF475569); // Slate 600 - Elevated

  // ==================== Text Colors ====================
  @override
  Color get textPrimary => const Color(0xFFFFFFFF); // White for high contrast

  @override
  Color get textSecondary => const Color(0xFFE2E8F0); // Slate 200 - Light grey

  @override
  Color get textTertiary => const Color(0xFF94A3B8); // Slate 400 - Medium grey

  @override
  Color get textDisabled => const Color(0xFF64748B); // Slate 500 - Disabled

  @override
  Color get textInverse => const Color(0xFF0F172A); // Dark for light backgrounds

  // ==================== Brand Colors ====================
  @override
  Color get primary => const Color(0xFF3B82F6); // Blue 500 - Brighter for dark mode

  @override
  Color get primaryVariant => const Color(0xFF60A5FA); // Blue 400 - Lighter variant

  @override
  Color get secondary => const Color(0xFF6366F1); // Indigo 500

  @override
  Color get secondaryVariant => const Color(0xFF818CF8); // Indigo 400

  // ==================== State Colors ====================
  @override
  Color get success => const Color(0xFF10B981); // Green 500 - Brighter

  @override
  Color get warning => const Color(0xFFF59E0B); // Amber 500 - Brighter

  @override
  Color get error => const Color(0xFFEF4444); // Red 500 - Brighter

  @override
  Color get info => const Color(0xFF06B6D4); // Cyan 500 - Brighter

  // ==================== Interactive Colors ====================
  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get onSecondary => const Color(0xFFFFFFFF);

  @override
  Color get onSurface => const Color(0xFFFFFFFF);

  @override
  Color get onBackground => const Color(0xFFFFFFFF);

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get onSuccess => const Color(0xFFFFFFFF);

  @override
  Color get onWarning => const Color(0xFF0F172A);

  // ==================== Border & Divider ====================
  @override
  Color get border => const Color(0xFF334155); // Slate 700 - Subtle border

  @override
  Color get divider => const Color(0xFF334155); // Slate 700

  @override
  Color get borderFocused => const Color(0xFF3B82F6); // Blue 500 - Focused

  @override
  Color get borderDisabled => const Color(0xFF475569); // Slate 600 - Disabled

  // ==================== Special Colors ====================
  @override
  Color get cardBackground => const Color(0xFF1E293B); // Slate 800

  @override
  Color get appBarBackground => const Color(0xFF1E293B); // Slate 800

  @override
  Color get bottomNavBackground => const Color(0xFF1E293B); // Slate 800

  @override
  Color get dialogBackground => const Color(0xFF1E293B); // Slate 800

  @override
  Color get bottomSheetBackground => const Color(0xFF1E293B); // Slate 800

  // ==================== Shadow & Overlay ====================
  @override
  Color get shadowColor => const Color(0xFF000000);

  @override
  Color get overlay => const Color(0xCC000000); // Darker overlay for dark mode

  @override
  Color get overlayDark => const Color(0xE6000000);

  @override
  Color get overlayLight => const Color(0x80000000);

  // ==================== Input & Form ====================
  @override
  Color get inputBackground => const Color(0xFF1E293B); // Slate 800

  @override
  Color get inputBorder => const Color(0xFF334155); // Slate 700

  @override
  Color get inputBorderFocused => const Color(0xFF3B82F6); // Blue 500

  @override
  Color get inputBorderError => const Color(0xFFEF4444); // Red 500

  @override
  Color get inputHint => const Color(0xFF94A3B8); // Slate 400

  // ==================== Additional Colors ====================
  @override
  Color get grey => const Color(0xFF64748B); // Slate 500

  @override
  Color get greyLight => const Color(0xFF94A3B8); // Slate 400

  @override
  Color get greyDark => const Color(0xFF475569); // Slate 600

  @override
  Color get offWhite => const Color(0xFFE2E8F0); // Slate 200

  @override
  Color get offBlack => const Color(0xFF0F172A); // Slate 900

  @override
  Color get white => const Color(0xFFFFFFFF);

  @override
  Color get black => const Color(0xFF0F172A); // Slate 900

  // ==================== Legacy Support ====================
  @override
  Color get gold => const Color(0xFFFBBF24); // Amber 400 - Brighter for dark mode

  @override
  Color get blue3 => const Color(0xFF06B6D4); // Cyan 500

  @override
  Color get pink => const Color(0xFFEC4899); // Pink 500 - Brighter

  @override
  Color get red2 => const Color(0xFFEF4444); // Red 500

  @override
  Color get greenText => const Color(0xFF10B981); // Green 500

  @override
  Color get offGreen => const Color(0xFF475569); // Slate 600

  @override
  Color get greyBorder => const Color(0xFF334155); // Slate 700

  @override
  Color get lighterOffWhite => const Color(0xFFE2E8F0); // Slate 200

  @override
  Color get yellow => const Color(0xFFF59E0B); // Amber 500

  @override
  Color get orange => const Color(0xFFF97316); // Orange 500 - Brighter
}
