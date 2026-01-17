import 'package:flutter/material.dart';
import 'package:people_voice/core/theme/color_scheme/dark_color_scheme.dart';
import '../color_scheme/app_color_scheme.dart';
import '../../resource/sizes/app_styles.dart';

/// Builds ThemeData from AppColorScheme
class AppThemeData {
  /// Build ThemeData for light or dark theme based on color scheme
  static ThemeData buildTheme(AppColorScheme colorScheme) {
    final isDark = colorScheme is DarkColorScheme;

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,

      // Color Scheme
      colorScheme: ColorScheme(
        brightness: isDark ? Brightness.dark : Brightness.light,
        primary: colorScheme.primary,
        onPrimary: colorScheme.onPrimary,
        primaryContainer: colorScheme.primaryVariant,
        onPrimaryContainer: colorScheme.onPrimary,
        secondary: colorScheme.secondary,
        onSecondary: colorScheme.onSecondary,
        secondaryContainer: colorScheme.secondaryVariant,
        onSecondaryContainer: colorScheme.onSecondary,
        tertiary: colorScheme.info,
        onTertiary: colorScheme.onPrimary,
        error: colorScheme.error,
        onError: colorScheme.onError,
        errorContainer: colorScheme.error.withOpacity(0.1),
        onErrorContainer: colorScheme.error,
        surface: colorScheme.surface,
        onSurface: colorScheme.onSurface,
        onSurfaceVariant: colorScheme.textSecondary,
        surfaceVariant: colorScheme.surfaceVariant,
        outline: colorScheme.border,
        outlineVariant: colorScheme.borderDisabled,
        shadow: colorScheme.shadowColor,
        scrim: colorScheme.overlay,
        inverseSurface: colorScheme.surfaceVariant,
        onInverseSurface: colorScheme.textInverse,
        inversePrimary: colorScheme.primary.withOpacity(0.5),
        surfaceTint: colorScheme.primary,
      ),

      // Primary Color
      primaryColor: colorScheme.primary,

      // Scaffold
      scaffoldBackgroundColor: colorScheme.background,

      // Card
      cardColor: colorScheme.cardBackground,
      cardTheme: CardThemeData(
        color: colorScheme.cardBackground,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.appBarBackground,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(
          color: colorScheme.onSurface,
          size: 24.0,
        ),
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: AppStyles.instance.fontFamily,
        ),
      ),

      // Dialog
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.dialogBackground,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        titleTextStyle: TextStyle(
          color: colorScheme.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        contentTextStyle: TextStyle(
          color: colorScheme.textSecondary,
          fontSize: 16,
          fontFamily: AppStyles.instance.fontFamily,
        ),
      ),

      // Bottom Sheet
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.bottomSheetBackground,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(16.0),
          ),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.inputBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12.0,
          vertical: 12.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: colorScheme.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: colorScheme.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide:
              BorderSide(color: colorScheme.inputBorderFocused, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: colorScheme.inputBorderError),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: colorScheme.inputBorderError, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: colorScheme.borderDisabled),
        ),
        hintStyle: TextStyle(
          color: colorScheme.inputHint,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        labelStyle: TextStyle(
          color: colorScheme.textSecondary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        errorStyle: TextStyle(
          color: colorScheme.error,
          fontFamily: AppStyles.instance.fontFamily,
        ),
      ),

      // Text Selection
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary.withOpacity(0.3),
        selectionHandleColor: colorScheme.primary,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        displayMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        displaySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        headlineLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        headlineMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        headlineSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: colorScheme.textSecondary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: colorScheme.textPrimary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          color: colorScheme.textSecondary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
        labelSmall: TextStyle(
          fontSize: 10,
          color: colorScheme.textTertiary,
          fontFamily: AppStyles.instance.fontFamily,
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          elevation: 2,
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 12.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: 12.0,
            vertical: 8.0,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.primary),
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 12.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        ),
      ),

      // Checkbox
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith<Color>((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.surface;
        }),
        checkColor: MaterialStateProperty.all(colorScheme.onPrimary),
        side: BorderSide(color: colorScheme.border),
      ),

      // Switch
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith<Color>((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.grey;
        }),
        trackColor: MaterialStateProperty.resolveWith<Color>((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary.withOpacity(0.5);
          }
          return colorScheme.greyLight;
        }),
      ),

      // Divider
      dividerTheme: DividerThemeData(
        color: colorScheme.divider,
        thickness: 1,
        space: 1,
      ),

      // Icon Theme
      iconTheme: IconThemeData(
        color: colorScheme.onSurface,
        size: 18.0,
      ),

      // Hint Color
      hintColor: colorScheme.inputHint,

      // Font Family
      fontFamily: AppStyles.instance.fontFamily,
    );
  }
}
