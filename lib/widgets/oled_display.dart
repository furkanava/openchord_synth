import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Matrix VFD / OLED-style display widget for OpenChord Workstation
class OledDisplay extends StatelessWidget {
  final String line1;
  final String line2;
  final String? line3;

  const OledDisplay({
    super.key,
    required this.line1,
    required this.line2,
    this.line3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.oledBg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: AppTheme.oledBorder,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.oledText.withValues(alpha: 0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            line1,
            style: GoogleFonts.shareTech(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppTheme.oledText,
              height: 1.2,
              shadows: [
                Shadow(
                  color: AppTheme.oledText.withValues(alpha: 0.6),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
          Text(
            line2,
            style: GoogleFonts.shareTech(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: AppTheme.oledTextDim,
              height: 1.3,
            ),
          ),
          if (line3 != null)
            Text(
              line3!,
              style: GoogleFonts.shareTech(
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: AppTheme.oledTextDim,
                height: 1.3,
              ),
            ),
        ],
      ),
    );
  }
}
