
import 'package:flutter/material.dart';
import 'screens/list_screen.dart';
import 'theme/app_theme.dart';

class KhatmahApp extends StatelessWidget {
  const KhatmahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khatmah Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      home: const ListScreen(),
    );
  }
}
