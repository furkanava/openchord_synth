import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Theme matching the physical HiChord device aesthetic
class AppTheme {
  AppTheme._();

  // Device body colors
  static const Color deviceBlue = Color(0xFF2A5B8C);
  static const Color deviceBlueDark = Color(0xFF1E3F63);
  static const Color deviceBlueLight = Color(0xFF3A7AB8);
  static const Color deviceFrame = Color(0xFF1A3A5C);

  // Button colors (physical white pads)
  static const Color padWhite = Color(0xFFF0EDE8);
  static const Color padWhitePressed = Color(0xFFD8D4CF);
  static const Color padShadow = Color(0xFF1A3050);

  // Function button colors (matching device)
  static const Color funcBlue = Color(0xFF4A90D9);
  static const Color funcYellow = Color(0xFFE8A838);
  static const Color funcRed = Color(0xFFCC4444);
  static const Color funcGreen = Color(0xFF5CAA5C);

  // OLED Display
  static const Color oledBg = Color(0xFF0A0A0A);
  static const Color oledText = Color(0xFF00E5FF);
  static const Color oledTextDim = Color(0xFF007888);

  // Speaker grille
  static const Color grilleBg = Color(0xFF1A3A5C);
  static const Color grilleHole = Color(0xFF0E2640);

  // Screen background
  static const Color screenBg = Color(0xFF0E1117);
  static const Color screenBgLight = Color(0xFF161B22);

  // Text
  static const Color textPrimary = Color(0xFFE6EDF3);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textMuted = Color(0xFF484F58);

  // Controls area
  static const Color controlBg = Color(0xFF161B22);
  static const Color controlBorder = Color(0xFF30363D);
  static const Color controlActive = Color(0xFF4A90D9);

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
