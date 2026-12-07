import 'package:flutter/material.dart';

/// Centralized light and dark themes matching the Route To-Do design system.
class AppTheme {
  static const Color primaryBlue = Color(0xFF5D9CEC);
  static const Color lightScaffoldBg = Color(0xFFDFECDB);
  static const Color darkScaffoldBg = Color(0xFF060E1E);
  static const Color darkSurface = Color(0xFF141922);
  static const Color successGreen = Color(0xFF61E757);
  static const Color dangerRed = Color(0xFFEC4B4B);

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primaryBlue,
      colorScheme: const ColorScheme.light(
        primary: primaryBlue,
        secondary: primaryBlue,
        surface: Colors.white,
        onSurface: Colors.black87,
      ),
      scaffoldBackgroundColor: lightScaffoldBg,
      cardColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: primaryBlue,
        unselectedItemColor: Color(0xFFC8C9CB),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      useMaterial3: false,
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryBlue,
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        secondary: primaryBlue,
        surface: darkSurface,
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: darkScaffoldBg,
      cardColor: darkSurface,
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryBlue,
        foregroundColor: darkScaffoldBg,
        elevation: 0,
        iconTheme: IconThemeData(color: darkScaffoldBg),
        titleTextStyle: TextStyle(
          color: darkScaffoldBg,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: primaryBlue,
        unselectedItemColor: Color(0xFFC8C9CB),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      useMaterial3: false,
    );
  }
}
