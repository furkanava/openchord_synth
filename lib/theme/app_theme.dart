import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Unique Studio Obsidian & Cyberpunk Dark aesthetic for OpenChord Workstation
class AppTheme {
  AppTheme._();

  // Device body colors - Studio Obsidian & Dark Slate Gradient
  static const Color deviceObsidianTop = Color(0xFF1F2230);
  static const Color deviceObsidian = Color(0xFF141622);
  static const Color deviceObsidianBottom = Color(0xFF090A10);
  static const Color deviceFrame = Color(0xFF2B3044);
  static const Color deviceGlowBorder = Color(0xFF00F5D4);

  // Button / Pad colors (Modern Dark Titanium Keys with Cyber Teal Accents)
  static const Color padDark = Color(0xFF262938);
  static const Color padDarkPressed = Color(0xFF10121A);
  static const Color padText = Color(0xFF00F5D4);
  static const Color padTextPressed = Color(0xFFFFFFFF);
  static const Color padShadow = Color(0xFF05060A);
  static const Color padBorder = Color(0xFF3B4058);
  static const Color padActiveBorder = Color(0xFF00E5FF);

  // Function & FX button colors (Vibrant Cyber Studio Palette)
  static const Color funcBlue = Color(0xFF2979FF);
  static const Color funcYellow = Color(0xFFFFB300);
  static const Color funcRed = Color(0xFFFF1744);
  static const Color funcGreen = Color(0xFF00E676);
  static const Color funcPurple = Color(0xFFD500F9);
  static const Color funcCyan = Color(0xFF00E5FF);

  // OLED Display (Matrix Cyber VFD Screen)
  static const Color oledBg = Color(0xFF060910);
  static const Color oledText = Color(0xFF00F5D4);
  static const Color oledTextDim = Color(0xFF00A38D);
  static const Color oledBorder = Color(0xFF1A2638);

  // Speaker grille
  static const Color grilleBg = Color(0xFF171A26);
  static const Color grilleHole = Color(0xFF0A0C12);

  // Screen background
  static const Color screenBg = Color(0xFF07080D);
  static const Color screenBgLight = Color(0xFF10131D);

  // Text
  static const Color textPrimary = Color(0xFFF0F4F8);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  // Controls area
  static const Color controlBg = Color(0xFF10131D);
  static const Color controlBorder = Color(0xFF262C3E);
  static const Color controlActive = Color(0xFF00F5D4);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: screenBg,
      colorScheme: const ColorScheme.dark(
        primary: controlActive,
        surface: controlBg,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          bodyLarge: TextStyle(color: textPrimary),
          bodyMedium: TextStyle(color: textSecondary),
          bodySmall: TextStyle(color: textMuted),
        ),
      ),
    );
  }
}
