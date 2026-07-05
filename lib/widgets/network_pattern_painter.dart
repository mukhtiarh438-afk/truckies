import 'package:flutter/material.dart';

class NetworkPatternPainter extends CustomPainter {
  const NetworkPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE8E8E8)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final linePaint = Paint()
      ..color = const Color(0xFFE8E8E8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Relative node positions
    final p1 = Offset(size.width - 20, 60);
    final p2 = Offset(size.width - 140, 40);
    final p3 = Offset(size.width - 80, 140);
    final p4 = Offset(size.width - 20, 240);

    // Draw connection lines
    canvas.drawLine(p1, p2, linePaint);
    canvas.drawLine(p2, p3, linePaint);
    canvas.drawLine(p1, p3, linePaint);
    canvas.drawLine(p3, p4, linePaint);

    // Draw hollow circles (solid outer + white inner)
    canvas.drawCircle(p1, 50, paint);
    canvas.drawCircle(p2, 40, paint);
    canvas.drawCircle(p3, 46, paint);
    canvas.drawCircle(p4, 36, paint);

    final whitePaint = Paint()
      ..color = const Color(0xFFFAF8F6)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(p1, 30, whitePaint);
    canvas.drawCircle(p2, 24, whitePaint);
    canvas.drawCircle(p3, 28, whitePaint);
    canvas.drawCircle(p4, 22, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
