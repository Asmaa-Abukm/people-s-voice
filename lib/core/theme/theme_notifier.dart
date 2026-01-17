import 'package:flutter/material.dart';
import 'theme_manager/theme_manager.dart';

/// ThemeNotifier wrapper for backward compatibility
/// Now uses ThemeManager internally
class ThemeNotifier extends ChangeNotifier {
  final ThemeManager _themeManager = ThemeManager();

  ThemeMode get themeMode => _themeManager.themeMode;

  bool get isDarkMode => _themeManager.isDarkMode;

  /// Initialize theme notifier
  /// Loads saved theme preference
  Future<void> init() async {
    await _themeManager.init();
    _themeManager.addListener(_onThemeChanged);
  }

  /// Toggle between light and dark theme
  Future<void> toggleTheme() async {
    await _themeManager.toggleTheme();
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    await _themeManager.setThemeMode(mode);
  }

  /// Update system dark mode preference
  void updateSystemDarkMode(bool isDark) {
    _themeManager.updateSystemDarkMode(isDark);
  }

  /// Get theme manager instance
  ThemeManager get themeManager => _themeManager;

  void _onThemeChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _themeManager.removeListener(_onThemeChanged);
    super.dispose();
  }
}
