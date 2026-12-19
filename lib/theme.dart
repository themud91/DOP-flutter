import 'package:flutter/material.dart';

// Palette reprise du site web (css/style.css)
class AppColors {
  static const bg = Color(0xFF0D0F12);
  static const surface = Color(0xFF171A1F);
  static const border = Color(0xFF2A2F37);
  static const text = Color(0xFFE6E8EB);
  static const muted = Color(0xFF8B929C);
  static const accent = Color(0xFF39FF88);
  static const red = Color(0xFFFF4D5E);
}

const String fontTitre = 'Orbitron';
const String fontTexte = 'ShareTechMono';

// Orbitron est une police variable, on fixe le poids via wght
const List<FontVariation> poidsGras = [FontVariation('wght', 700)];

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bg,
    fontFamily: fontTexte,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      surface: AppColors.surface,
    ),
    textTheme: ThemeData.dark().textTheme.apply(
          fontFamily: fontTexte,
          bodyColor: AppColors.text,
          displayColor: AppColors.text,
        ),
  );
}
