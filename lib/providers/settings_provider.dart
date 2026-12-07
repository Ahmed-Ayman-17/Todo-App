import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages app-wide theme mode (Light/Dark) and locale (English/Arabic)
/// with persistent storage via [SharedPreferences].
class SettingsProvider extends ChangeNotifier {
  static const String _themeKey = 'is_dark_mode';
  static const String _languageKey = 'language_code';

  ThemeMode themeMode = ThemeMode.light;
  Locale locale = const Locale('en');

  bool get isDark => themeMode == ThemeMode.dark;
  bool get isArabic => locale.languageCode == 'ar';

  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isDarkSaved = prefs.getBool(_themeKey) ?? false;
      final languageCode = prefs.getString(_languageKey) ?? 'en';

      themeMode = isDarkSaved ? ThemeMode.dark : ThemeMode.light;
      locale = Locale(languageCode);
      notifyListeners();
    } catch (_) {
      // Fall back to default light theme and English locale if prefs fail.
    }
  }

  Future<void> changeTheme(ThemeMode newMode) async {
    if (themeMode == newMode) return;
    themeMode = newMode;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, newMode == ThemeMode.dark);
    } catch (_) {}
  }

  Future<void> changeLanguage(String languageCode) async {
    if (locale.languageCode == languageCode) return;
    locale = Locale(languageCode);
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
    } catch (_) {}
  }
}
