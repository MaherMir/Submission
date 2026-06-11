import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashLoader extends StatelessWidget {
  final AnimationController controller;

  const SplashLoader({super.key, required this.controller});
  // loading icon made by ai :)
  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: controller,
      child: SizedBox(
        width: 76.w,
        height: 76.h,
        child: CustomPaint(painter: _RectLoaderPainter()),
      ),
    );
  }
}

class _RectLoaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const int count = 12;

    // Rectangle dimensions
    const double rectWidth = 3.5;
    const double rectHeight = 9.0;
    const double cornerRadius = 2.0;

    for (int i = 0; i < count; i++) {
      final double angle = (i * 2 * math.pi) / count;
      final double t = i / count;
      final double opacity = 0.08 + 0.30 * t;

      final paint = Paint()
        ..color = Colors.white.withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      // Position each rectangle around the circle
      final double x = center.dx + radius * math.sin(angle);
      final double y = center.dy - radius * math.cos(angle);

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(angle);

      // Draw rounded rectangle
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset.zero,
          width: rectWidth,
          height: rectHeight,
        ),
        const Radius.circular(cornerRadius),
      );

      canvas.drawRRect(rect, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
