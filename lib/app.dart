import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'shell_screen.dart';
import 'theme/app_theme.dart';
import 'theme/app_colors.dart';

class KhatmahApp extends StatefulWidget {
  const KhatmahApp({super.key});

  @override
  State<KhatmahApp> createState() => _KhatmahAppState();
}

class _KhatmahAppState extends State<KhatmahApp> {

  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  // LOAD SAVED THEME
  Future<void> _loadThemePreference() async {

    final prefs = await SharedPreferences.getInstance();

    final savedTheme =
        prefs.getBool('dark_mode') ?? false;

    if (!mounted) return;

    setState(() {
      _isDarkMode = savedTheme;
      AppColors.isDarkMode = savedTheme;
    });
  }

  // CHANGE AND SAVE THEME
  Future<void> _setDarkMode(bool value) async {

    setState(() {
      _isDarkMode = value;
      AppColors.isDarkMode = value;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('dark_mode', value);
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'Khatmah Tracker',

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: _isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      home: ShellScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: _setDarkMode,
      ),
    );
  }
}
