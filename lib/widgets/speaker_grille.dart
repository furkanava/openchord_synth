import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Speaker grille widget mimicking the physical HiChord's speaker holes
class SpeakerGrille extends StatelessWidget {
  final double width;
  final double height;

  const SpeakerGrille({
    super.key,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppTheme.grilleBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CustomPaint(
          size: Size(width, height),
          painter: _GrillePainter(),
        ),
      ),
    );
  }
}

class _GrillePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final holePaint = Paint()
      ..color = AppTheme.grilleHole
      ..style = PaintingStyle.fill;

    final holeRadius = 2.8;
    final spacingX = 8.5;
    final spacingY = 7.5;
    final offsetX = 6.0;
    final offsetY = 6.0;

    // Calculate how many holes fit
    final cols = ((size.width - offsetX * 2) / spacingX).floor() + 1;
    final rows = ((size.height - offsetY * 2) / spacingY).floor() + 1;

    // Center of grille for circular masking
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final maxRadius = min(size.width, size.height) / 2 - 2;

    for (int row = 0; row < rows; row++) {
      final yShift = (row % 2 == 1) ? spacingX / 2 : 0.0;
      for (int col = 0; col < cols; col++) {
        final x = offsetX + col * spacingX + yShift;
        final y = offsetY + row * spacingY;

        // Circular mask - only draw holes within circle
        final dx = x - centerX;
        final dy = y - centerY;
        if (sqrt(dx * dx + dy * dy) < maxRadius) {
          canvas.drawCircle(Offset(x, y), holeRadius, holePaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
