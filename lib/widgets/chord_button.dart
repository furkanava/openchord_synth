import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Physical-looking chord pad button mimicking HiChord's white keys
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
              color: Color.lerp(
                AppTheme.padWhite,
                AppTheme.padWhitePressed,
                pressed,
              ),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: const Color(0xFFCCC8C0),
                width: 0.5,
              ),
              boxShadow: [
                // Bottom shadow (gives 3D raised effect)
                BoxShadow(
                  color: AppTheme.padShadow.withOpacity(0.5 - pressed * 0.35),
                  offset: Offset(0, 3 - pressed * 2),
                  blurRadius: 4 - pressed * 3,
                ),
                // Subtle inner light on top edge
                BoxShadow(
                  color: Colors.white.withOpacity(0.6 - pressed * 0.3),
                  offset: Offset(0, -1 + pressed),
                  blurRadius: 1,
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
                        const Color(0xFF2A2A2A),
                        const Color(0xFF555555),
                        pressed,
                      ),
                      letterSpacing: 0.5,
                    ),
                  ),
                  if (widget.subLabel != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      widget.subLabel!,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: Color.lerp(
                          const Color(0xFF666666),
                          const Color(0xFF888888),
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
