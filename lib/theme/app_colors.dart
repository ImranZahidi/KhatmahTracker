import 'package:flutter/material.dart';

class AppColors {
  // Current theme state
  static bool isDarkMode = false;

  // LIGHT MODE
  static const Color lightPrimary = Color(0xFF315C4B);
  static const Color lightSecondary = Color(0xFF8BA58F);
  static const Color lightBackground = Color(0xFFF5F7F3);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF26332D);
  static const Color lightMuted = Color(0xFF77827B);
  static const Color lightBorder = Color(0xFFE3E9E3);

  // DARK MODE
  static const Color darkPrimary = Color(0xFF9CCDB1);
  static const Color darkSecondary = Color(0xFFB0C6B5);
  static const Color darkBackground = Color(0xFF101A16);
  static const Color darkSurface = Color(0xFF1B2922);
  static const Color darkText = Color(0xFFEAF1EC);
  static const Color darkMuted = Color(0xFFAAB8AF);
  static const Color darkBorder = Color(0xFF34483D);

  // DYNAMIC COLOURS
  static Color get primary =>
      isDarkMode ? darkPrimary : lightPrimary;

  static Color get secondary =>
      isDarkMode ? darkSecondary : lightSecondary;

  static Color get background =>
      isDarkMode ? darkBackground : lightBackground;

  static Color get surface =>
      isDarkMode ? darkSurface : lightSurface;

  static Color get text =>
      isDarkMode ? darkText : lightText;

  static Color get muted =>
      isDarkMode ? darkMuted : lightMuted;

  static Color get border =>
      isDarkMode ? darkBorder : lightBorder;

  // Text and icons that sit ON the primary colour
  // (white on dark green in light mode, dark green on mint in dark mode)
  static Color get onPrimary =>
      isDarkMode ? const Color(0xFF0F2A1E) : Colors.white;

  // "Completed" badge colour, brighter in dark mode so it can be read
  static Color get success =>
      isDarkMode ? const Color(0xFF6FCF97) : completed;

  // OTHER COLOURS
  static const Color accent = Color(0xFFD7B978);

  static const Color completed = Color(0xFF4D8765);
  static const Color inProgress = Color(0xFFD1A34B);
  static const Color notStarted = Color(0xFF9AA39C);
}
