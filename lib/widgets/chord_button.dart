import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Studio Pad widget with glowing Cyber Teal accents for OpenChord Workstation
class ChordPad extends StatefulWidget {
  final String label;
  final String? subLabel;
  final bool isPressed;
  final VoidCallback onPressed;
  final VoidCallback onReleased;
  final double width;
  final double height;

  const ChordPad({
    super.key,
    required this.label,
    this.subLabel,
    required this.isPressed,
    required this.onPressed,
    required this.onReleased,
    this.width = 70,
    this.height = 64,
  });

  @override
  State<ChordPad> createState() => _ChordPadState();
}

class _ChordPadState extends State<ChordPad>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pressAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 60),
    );
    _pressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void didUpdateWidget(ChordPad oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPressed && !oldWidget.isPressed) {
      _controller.forward();
    } else if (!widget.isPressed && oldWidget.isPressed) {
      _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => widget.onPressed(),
      onTapUp: (_) => widget.onReleased(),
      onTapCancel: () => widget.onReleased(),
      child: AnimatedBuilder(
        animation: _pressAnimation,
        builder: (context, _) {
          final pressed = _pressAnimation.value;
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.lerp(AppTheme.padDark, AppTheme.padDarkPressed, pressed)!,
                  Color.lerp(const Color(0xFF1B1E2B), AppTheme.padDarkPressed, pressed)!,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Color.lerp(
                  AppTheme.padBorder,
                  AppTheme.padActiveBorder,
                  pressed,
                )!,
                width: 1.2 + pressed * 0.8,
              ),
              boxShadow: [
                // Outer glow on press
                if (pressed > 0.1)
                  BoxShadow(
                    color: AppTheme.padActiveBorder.withValues(alpha: 0.4 * pressed),
                    blurRadius: 10 * pressed,
                    spreadRadius: 1 * pressed,
                  ),
                // Bottom 3D shadow
                BoxShadow(
                  color: AppTheme.padShadow.withValues(alpha: 0.8 - pressed * 0.4),
                  offset: Offset(0, 4 - pressed * 3),
                  blurRadius: 5 - pressed * 3,
                ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color.lerp(
                        AppTheme.padText,
                        AppTheme.padTextPressed,
                        pressed,
                      ),
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: AppTheme.padText.withValues(alpha: 0.5),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),
                  if (widget.subLabel != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      widget.subLabel!,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: Color.lerp(
                          AppTheme.textSecondary,
                          AppTheme.padText,
                          pressed,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
