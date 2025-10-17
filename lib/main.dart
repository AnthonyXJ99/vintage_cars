import 'package:flutter/material.dart';
import 'package:vintaje_cars/presentation/screens/home_screen.dart';
import 'package:vintaje_cars/presentation/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gltf Models',
      theme: AppTheme().getTheme(),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
