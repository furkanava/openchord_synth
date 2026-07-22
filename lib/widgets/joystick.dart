import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/music_theory.dart';
import '../theme/app_theme.dart';

/// A virtual joystick that mimics the physical joystick on the HiChord device.
/// It maps 8 directions to different chord types.
class Joystick extends StatefulWidget {
  final double size;
  final ValueChanged<ChordType?> onDirectionChanged;

  const Joystick({
    super.key,
    this.size = 60,
    required this.onDirectionChanged,
  });

  @override
  State<Joystick> createState() => _JoystickState();
}

class _JoystickState extends State<Joystick> {
  Offset _dragPosition = Offset.zero;
  ChordType? _currentType;

  // Center of the joystick
  Offset get _center => Offset(widget.size / 2, widget.size / 2);

  void _updatePosition(Offset localPosition) {
    // Calculate distance and angle from center
    final dx = localPosition.dx - _center.dx;
    final dy = localPosition.dy - _center.dy;
    
    final distance = math.sqrt(dx * dx + dy * dy);
    final maxDistance = widget.size / 2 - 10; // 10 is knob radius

    if (distance <= maxDistance) {
      setState(() {
        _dragPosition = localPosition;
      });
    } else {
      // Clamp to edge
      final ratio = maxDistance / distance;
      setState(() {
        _dragPosition = Offset(
          _center.dx + dx * ratio,
          _center.dy + dy * ratio,
        );
      });
    }

    _determineChordType(dx, dy, distance, maxDistance);
  }

  void _determineChordType(double dx, double dy, double distance, double maxDistance) {
    if (distance < maxDistance * 0.3) {
      // Deadzone - return to default (AUTO)
      if (_currentType != null) {
        _currentType = null;
        widget.onDirectionChanged(null);
      }
      return;
    }

    // Calculate angle in degrees (0 is right, 90 is down, 180 is left, -90 is up)
    double angle = math.atan2(dy, dx) * 180 / math.pi;
    if (angle < 0) angle += 360;

    ChordType newType;

    // Map 8 directions
    if (angle >= 337.5 || angle < 22.5) {
      newType = ChordType.minor7; // Right
    } else if (angle >= 22.5 && angle < 67.5) {
      newType = ChordType.augmented; // Down-Right
    } else if (angle >= 67.5 && angle < 112.5) {
      newType = ChordType.minor; // Down
    } else if (angle >= 112.5 && angle < 157.5) {
      newType = ChordType.diminished; // Down-Left
    } else if (angle >= 157.5 && angle < 202.5) {
      newType = ChordType.dominant7; // Left
    } else if (angle >= 202.5 && angle < 247.5) {
      newType = ChordType.sus4; // Up-Left
    } else if (angle >= 247.5 && angle < 292.5) {
      newType = ChordType.major; // Up
    } else {
      newType = ChordType.sus2; // Up-Right
    }

    if (newType != _currentType) {
      _currentType = newType;
      widget.onDirectionChanged(newType);
    }
  }

  void _resetPosition() {
    setState(() {
      _dragPosition = _center;
      _currentType = null;
    });
    widget.onDirectionChanged(null);
  }

  @override
  void initState() {
    super.initState();
    _dragPosition = _center;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) => _updatePosition(details.localPosition),
      onPanUpdate: (details) => _updatePosition(details.localPosition),
      onPanEnd: (_) => _resetPosition(),
      onPanCancel: () => _resetPosition(),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: const Color(0xFF161616), // Dark well
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.05),
              offset: const Offset(0, 1),
              blurRadius: 1,
            ),
            const BoxShadow(
              color: Colors.black87,
              offset: Offset(0, 2),
              blurRadius: 4,
              spreadRadius: 1,
              blurStyle: BlurStyle.inner,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Center marker
            Center(
              child: Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Colors.white12,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            // The Joystick Knob
            Positioned(
              left: _dragPosition.dx - 18,
              top: _dragPosition.dy - 18,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF444444), width: 1.5),
                  gradient: const RadialGradient(
                    center: Alignment(-0.2, -0.3),
                    colors: [
                      Color(0xFF555555),
                      Color(0xFF2A2A2A),
                      Color(0xFF111111),
                    ],
                    stops: [0.0, 0.6, 1.0],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.8),
                      offset: Offset(
                        (_center.dx - _dragPosition.dx) * 0.1,
                        (_center.dy - _dragPosition.dy) * 0.1 + 4,
                      ),
                      blurRadius: 6,
                    ),
                  ],
                ),
                // Inner concentric circle texture for grip
                child: Center(
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF111111), width: 1),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
