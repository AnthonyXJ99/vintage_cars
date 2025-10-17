import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vintaje_cars/presentation/theme/color_schemes.dart';

class AppTheme {
  ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        colorScheme: AppColorSchemes.lightColorScheme,
        textTheme: GoogleFonts.oldStandardTtTextTheme(),
      );
}