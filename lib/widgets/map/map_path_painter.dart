import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class MapPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.path
      ..style = PaintingStyle.stroke
      ..strokeWidth = 60
      ..strokeCap = StrokeCap.round;

    final path = Path();
    
    // Başlangıç noktası
    path.moveTo(size.width * 0.25, size.height * 0.95);

    // Birinci Kıvrım (Sola 'S')
    path.cubicTo(
      size.width * 0.25, size.height * 0.75,
      size.width * 0.75, size.height * 0.65,
      size.width * 0.75, size.height * 0.50,
    );

    // İkinci Kıvrım (Sağa 'S')
    path.cubicTo(
      size.width * 0.75, size.height * 0.35,
      size.width * 0.25, size.height * 0.25,
      size.width * 0.25, size.height * 0.10,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}