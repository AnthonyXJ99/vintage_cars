import 'package:flutter/material.dart';
import 'package:card_models/presentation/screens/home_screen.dart';
import 'package:card_models/presentation/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gltf Models',
      theme: AppTheme().getLightTheme(),
      darkTheme: AppTheme().getDarkTheme(),
      themeMode: ThemeMode.light,
      home: const HomeScreen(),
    );
  }
}