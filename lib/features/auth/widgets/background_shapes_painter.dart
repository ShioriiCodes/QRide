import 'package:flutter/material.dart';
import 'package:qride_app/core/theme/app_theme.dart';

class BackgroundShapesPainter extends CustomPainter {
  const BackgroundShapesPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final topPaint = Paint()
      ..shader = AppTheme.authBlueGradient
          .createShader(Rect.fromLTWH(0, 0, size.width * 0.6, size.height * 0.35))
      ..colorFilter = ColorFilter.mode(
        Colors.white.withValues(alpha: isDark ? 0.08 : 0.0),
        BlendMode.srcATop,
      );

    final bottomPaint = Paint()
      ..shader = AppTheme.authBlueGradient
          .createShader(Rect.fromLTWH(size.width * 0.45, size.height * 0.65, size.width, size.height))
      ..colorFilter = ColorFilter.mode(
        Colors.white.withValues(alpha: isDark ? 0.2 : 0.28),
        BlendMode.srcATop,
      );

    final topPath = Path()
      ..moveTo(size.width * 0.36, 0)
      ..quadraticBezierTo(size.width * 0.9, size.height * 0.02, size.width, size.height * 0.28)
      ..lineTo(size.width, 0)
      ..close();

    final bottomPath = Path()
      ..moveTo(0, size.height * 0.74)
      ..quadraticBezierTo(size.width * 0.18, size.height * 0.62, size.width * 0.42, size.height * 0.7)
      ..quadraticBezierTo(size.width * 0.1, size.height * 0.92, 0, size.height)
      ..close();

    canvas.drawPath(topPath, topPaint);
    canvas.drawPath(bottomPath, bottomPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
