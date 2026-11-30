import 'package:flutter/material.dart';

import 'setup_screen.dart';

void main() => runApp(const AmpawApp());

class AmpawApp extends StatelessWidget {
  const AmpawApp({super.key});

  @override
  Widget build(BuildContext context) {
    const red = Color(0xFFC62828);
    return MaterialApp(
      title: 'Ampaw',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: red,
          secondary: const Color(0xFF2E7D32),
          surface: const Color(0xFFFFF8E1),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8E1),
      ),
      home: const SetupScreen(),
    );
  }
}
