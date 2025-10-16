
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:card_models/presentation/theme/color_schemes.dart';

class AppTheme {
  ThemeData getLightTheme() => ThemeData(
        useMaterial3: true,
        colorScheme: AppColorSchemes.lightColorScheme,
        textTheme: GoogleFonts.oldStandardTtTextTheme(),
      );

  ThemeData getDarkTheme() => ThemeData(
        useMaterial3: true,
        colorScheme: AppColorSchemes.darkColorScheme,
        textTheme: GoogleFonts.oldStandardTtTextTheme(
          ThemeData.dark().textTheme,
        ),
      );
}
