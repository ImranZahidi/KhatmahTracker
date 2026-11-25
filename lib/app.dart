
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

class KhatmahApp extends StatelessWidget {
  const KhatmahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khatmah Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Khatmah Tracker'),
        ),
        body: Center(
          child: const Text(
            'Your Quran reading library will appear here.',
          ),
        ),
      ),
    );
  }
}
