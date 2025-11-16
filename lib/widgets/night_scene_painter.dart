import 'package:flutter/material.dart';

class NightScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw stars
    final starPaint = Paint()..color = Colors.white.withOpacity(0.8);
    for (int i = 0; i < 20; i++) {
      final x = (i * 37.5) % size.width;
      final y = (i * 23.7) % (size.height * 0.6);
      canvas.drawCircle(Offset(x, y), 2, starPaint);
    }
    
    // Draw moon
    final moonPaint = Paint()..color = Colors.yellow.shade200;
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.15),
      30,
      moonPaint,
    );
    
    // Draw pier (simplified)
    final pierPaint = Paint()..color = Colors.brown.shade700;
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.7, size.width, size.height * 0.3),
      pierPaint,
    );
    
    // Draw lights on pier
    final lightPaint = Paint()..color = Colors.yellow.shade300;
    for (int i = 0; i < 5; i++) {
      final x = (size.width / 6) * (i + 1);
      canvas.drawCircle(
        Offset(x, size.height * 0.75),
        8,
        lightPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

