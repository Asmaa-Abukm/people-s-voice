import 'package:flutter/material.dart';
import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import '../color_scheme/app_color_scheme.dart';
import '../color_scheme/light_color_scheme.dart';
import '../color_scheme/dark_color_scheme.dart';

/// Manages app theme state and color schemes
/// Handles theme mode switching, persistence, and color scheme selection
class ThemeManager extends ChangeNotifier {
  static ThemeManager? _instance;
  ThemeMode _themeMode = ThemeMode.system;
  AppColorScheme _currentColorScheme = LightColorScheme();
  bool _isSystemDark = false;
  bool _isInitialized = false;

  ThemeManager._();

  /// Get singleton instance
  factory ThemeManager() {
    _instance ??= ThemeManager._();
    return _instance!;
  }

  /// Get current theme mode
  ThemeMode get themeMode => _themeMode;

  /// Get current color scheme
  AppColorScheme get colorScheme => _currentColorScheme;

  /// Check if currently in dark mode
  bool get isDarkMode => _currentColorScheme is DarkColorScheme;

  /// Check if theme mode is system
  bool get isSystemMode => _themeMode == ThemeMode.system;

  /// Initialize theme manager
  /// Loads saved theme preference from storage
  Future<void> init({bool shouldNotify = true}) async {
    if (_isInitialized) return;
    
    // Load saved theme mode
    final savedThemeMode = SharedPreferencesManger.instance.getString(
      SharedPreferencesKeys.themeMode,
    );
    
    if (savedThemeMode != null && savedThemeMode.isNotEmpty) {
      // Convert string to ThemeMode
      if (savedThemeMode == 'light') {
        _themeMode = ThemeMode.light;
      } else if (savedThemeMode == 'dark') {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.system;
      }
    } else {
      // Default to system theme
      _themeMode = ThemeMode.system;
    }

    // Update color scheme based on current mode
    _updateColorScheme();
    _isInitialized = true;
    
    if (shouldNotify) {
      notifyListeners();
    }
  }

  /// Set theme mode
  /// [mode] - The theme mode to set (light, dark, or system)
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    _updateColorScheme();

    // Save to storage
    String themeModeString;
    switch (mode) {
      case ThemeMode.light:
        themeModeString = 'light';
        break;
      case ThemeMode.dark:
        themeModeString = 'dark';
        break;
      case ThemeMode.system:
        themeModeString = 'system';
        break;
    }
    
    SharedPreferencesManger.instance.setString(
      SharedPreferencesKeys.themeMode,
      themeModeString,
    );
    notifyListeners();
  }

  /// Toggle between light and dark mode
  /// If currently on system mode, switches to light mode
  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.system) {
      // If system mode, switch to opposite of current system preference
      await setThemeMode(_isSystemDark ? ThemeMode.light : ThemeMode.dark);
    } else if (_themeMode == ThemeMode.light) {
      await setThemeMode(ThemeMode.dark);
    } else {
      await setThemeMode(ThemeMode.light);
    }
  }

  /// Update system dark mode preference
  /// Called when system theme changes
  void updateSystemDarkMode(bool isDark) {
    if (_isSystemDark != isDark) {
      _isSystemDark = isDark;
      if (_themeMode == ThemeMode.system) {
        _updateColorScheme();
        notifyListeners();
      }
    }
  }

  /// Update color scheme based on current theme mode
  void _updateColorScheme() {
    bool shouldUseDark;

    switch (_themeMode) {
      case ThemeMode.light:
        shouldUseDark = false;
        break;
      case ThemeMode.dark:
        shouldUseDark = true;
        break;
      case ThemeMode.system:
        shouldUseDark = _isSystemDark;
        break;
    }

    _currentColorScheme = shouldUseDark ? DarkColorScheme() : LightColorScheme();
  }

  /// Get brightness based on current theme
  Brightness get brightness => isDarkMode ? Brightness.dark : Brightness.light;

  /// Reset to default (system theme)
  Future<void> reset() async {
    await setThemeMode(ThemeMode.system);
  }
}
