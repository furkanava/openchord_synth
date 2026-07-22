import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// OLED-style display widget mimicking the tiny screen on HiChord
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.oledBg,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: Colors.black,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.oledText.withOpacity(0.05),
            blurRadius: 8,
            spreadRadius: 0,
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
            ),
          ),
          Text(
            line2,
            style: GoogleFonts.shareTech(
              fontSize: 9,
              fontWeight: FontWeight.w400,
              color: AppTheme.oledTextDim,
              height: 1.3,
            ),
          ),
          if (line3 != null)
            Text(
              line3!,
              style: GoogleFonts.shareTech(
                fontSize: 9,
                fontWeight: FontWeight.w400,
                color: AppTheme.oledTextDim,
                height: 1.3,
              ),
            ),
        ],
      ),
    );
  }
}
