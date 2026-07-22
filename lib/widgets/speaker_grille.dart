import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Cyber Audio Spectrum Visualizer widget replacing old speaker grille
class SpectrumAnalyzer extends StatefulWidget {
  final double width;
  final double height;
  final bool isPlaying;

  const SpectrumAnalyzer({
    super.key,
    required this.width,
    required this.height,
    this.isPlaying = false,
  });

  @override
  State<SpectrumAnalyzer> createState() => _SpectrumAnalyzerState();
}

class _SpectrumAnalyzerState extends State<SpectrumAnalyzer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  final int _barCount = 9;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppTheme.oledBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.oledBorder,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.controlActive.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(_barCount, (index) {
              final val = widget.isPlaying
                  ? (0.2 + _random.nextDouble() * 0.8)
                  : (0.1 + sin(index * 0.8 + _controller.value * pi) * 0.15).abs();

              final heightFactor = val.clamp(0.08, 0.95);

              return Flexible(
                child: Container(
                  width: 5,
                  height: widget.height * heightFactor,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: heightFactor > 0.75
                          ? [AppTheme.funcRed, AppTheme.funcYellow, AppTheme.padText]
                          : [AppTheme.padText, AppTheme.funcCyan],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.padText.withValues(alpha: 0.4 * heightFactor),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}

/// Kept for backwards compatibility
typedef SpeakerGrille = SpectrumAnalyzer;
