
import 'package:flutter/material.dart';

class AppColorSchemes {
  static const ColorScheme lightColorScheme = ColorScheme.light(
    primary: Colors.white,
    secondary: Colors.white,
    background: Colors.white,
    surface: Colors.white,
    onPrimary: Colors.black,
    onSecondary: Colors.black,
    onBackground: Colors.black,
    onSurface: Colors.black,
  );

  static const ColorScheme darkColorScheme = ColorScheme.dark(
    primary: Color(0xFF1E1E1E),
    secondary: Color(0xFF111111),
    background: Color(0xFF111111),
    surface: Color(0xFF1E1E1E),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onBackground: Colors.white,
    onSurface: Colors.white,
  );
}
