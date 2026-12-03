
import 'package:flutter/material.dart';
import 'package:khatmah_tracker/shell_screen.dart';
import 'theme/app_theme.dart';

class KhatmahApp extends StatelessWidget {
  const KhatmahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khatmah Tracker',
      debugShowCheckedModeBanner: false,        // Remove debug banner in the top right
      theme: AppTheme.lightTheme,

      home: const ShellScreen(),                // When initially loading the app, load the shell screen first(home screen)
    );
  }
}
