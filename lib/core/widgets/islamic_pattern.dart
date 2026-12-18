import 'dart:math' as math;

import 'package:flutter/material.dart';

/// زخرفة إسلامية خفيفة: نجوم ثمانية مرسومة بخطوط ذهبية شفافة.
class IslamicPattern extends StatelessWidget {
  final Color color;
  final double opacity;
  const IslamicPattern(
      {super.key, this.color = const Color(0xFFB98B31), this.opacity = 0.12});

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: CustomPaint(
          painter: _PatternPainter(color.withValues(alpha: opacity)),
          size: Size.infinite,
        ),
      );
}

class _PatternPainter extends CustomPainter {
  final Color color;
  _PatternPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    const step = 72.0;
    for (var x = step / 2; x < size.width + step; x += step) {
      for (var y = step / 2; y < size.height + step; y += step) {
        _star(canvas, Offset(x, y), 22, paint);
        canvas.drawCircle(Offset(x, y), 5, paint);
      }
    }
  }

  void _star(Canvas canvas, Offset center, double radius, Paint paint) {
    for (final rotation in [0.0, math.pi / 4]) {
      final path = Path();
      for (var i = 0; i < 4; i++) {
        final angle = rotation + i * math.pi / 2;
        final point = center +
            Offset(math.cos(angle) * radius, math.sin(angle) * radius);
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
