import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Small colored function button matching HiChord's top buttons
class FuncButton extends StatefulWidget {
  final Color color;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;
  final double size;

  const FuncButton({
    super.key,
    required this.color,
    required this.icon,
    required this.isActive,
    required this.onTap,
    this.size = 36,
  });

  @override
  State<FuncButton> createState() => _FuncButtonState();
}

class _FuncButtonState extends State<FuncButton> {
  bool _isDown = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isDown = true),
      onTapUp: (_) {
        setState(() => _isDown = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isDown = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: _isDown
              ? widget.color.withOpacity(0.7)
              : widget.color,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: widget.isActive
                ? Colors.white.withOpacity(0.5)
                : Colors.black.withOpacity(0.3),
            width: widget.isActive ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              offset: Offset(0, _isDown ? 1 : 2),
              blurRadius: _isDown ? 1 : 3,
            ),
            if (widget.isActive)
              BoxShadow(
                color: widget.color.withOpacity(0.4),
                blurRadius: 8,
                spreadRadius: 1,
              ),
          ],
        ),
        child: Icon(
          widget.icon,
          color: Colors.white.withOpacity(widget.isActive ? 1.0 : 0.85),
          size: widget.size * 0.48,
        ),
      ),
    );
  }
}
