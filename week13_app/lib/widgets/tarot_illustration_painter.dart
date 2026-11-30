import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'package:week13_app/models/tarot_card.dart';

/// Custom painter for tarot card illustrations based on card type.
class TarotIllustrationPainter extends CustomPainter {
  /// Creates a [TarotIllustrationPainter].
  const TarotIllustrationPainter({required this.cardType});

  /// The type of tarot card to draw.
  final TarotCardType cardType;

  @override
  void paint(Canvas canvas, Size size) {
    switch (cardType) {
      case TarotCardType.theSun:
        _drawSun(canvas, size);
        break;
      case TarotCardType.theStar:
        _drawStar(canvas, size);
        break;
      case TarotCardType.theMoon:
        _drawMoon(canvas, size);
        break;
      case TarotCardType.theFool:
      case TarotCardType.theMagician:
      case TarotCardType.wheelOfFortune:
        _drawStar(canvas, size);
        break;
    }
  }

  void _drawSun(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;

    // Background gradient (warm sky)
    final Rect rect = Offset.zero & size;
    final Paint skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[Color(0xFFF7EEDD), Color(0xFFEADBC8)],
      ).createShader(rect);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(8)),
      skyPaint,
    );

    // Subtle background stars / sparkles
    final Paint sparklePaint = Paint()
      ..color = const Color(0xFFC7B198)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    _drawSparkle(canvas, Offset(width * 0.18, height * 0.18), 4, sparklePaint);
    _drawSparkle(canvas, Offset(width * 0.82, height * 0.22), 4, sparklePaint);

    // Sun Rays
    final Offset sunCenter = Offset(width * 0.5, height * 0.36);
    final double rayInnerRadius = width * 0.22;
    final double rayOuterRadius = width * 0.38;
    final Paint rayPaint = Paint()
      ..color = const Color(0xFF6B5B53)
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    const int rayCount = 20;
    for (int i = 0; i < rayCount; i++) {
      final double angle = (i * 2 * math.pi) / rayCount;
      final double innerX = sunCenter.dx + rayInnerRadius * math.cos(angle);
      final double innerY = sunCenter.dy + rayInnerRadius * math.sin(angle);
      final double outerX = sunCenter.dx + rayOuterRadius * math.cos(angle);
      final double outerY = sunCenter.dy + rayOuterRadius * math.sin(angle);
      canvas.drawLine(Offset(innerX, innerY), Offset(outerX, outerY), rayPaint);
    }

    // Sun Body
    final Paint sunPaint = Paint()
      ..color = const Color(0xFFE89874)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(sunCenter, width * 0.19, sunPaint);

    final Paint sunStroke = Paint()
      ..color = const Color(0xFF6B5B53)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(sunCenter, width * 0.19, sunStroke);

    // Gentle facial features
    final Paint facePaint = Paint()
      ..color = const Color(0xFF6B5B53)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    // Closed smiling eyes
    final Path leftEye = Path()
      ..addArc(
        Rect.fromCenter(
          center: Offset(sunCenter.dx - width * 0.07, sunCenter.dy - height * 0.01),
          width: width * 0.05,
          height: height * 0.03,
        ),
        math.pi,
        math.pi,
      );
    final Path rightEye = Path()
      ..addArc(
        Rect.fromCenter(
          center: Offset(sunCenter.dx + width * 0.07, sunCenter.dy - height * 0.01),
          width: width * 0.05,
          height: height * 0.03,
        ),
        math.pi,
        math.pi,
      );
    canvas.drawPath(leftEye, facePaint);
    canvas.drawPath(rightEye, facePaint);

    // Subtle nose
    final Path nose = Path()
      ..moveTo(sunCenter.dx, sunCenter.dy + height * 0.005)
      ..lineTo(sunCenter.dx - 2, sunCenter.dy + height * 0.02)
      ..lineTo(sunCenter.dx + 2, sunCenter.dy + height * 0.02);
    canvas.drawPath(nose, facePaint);

    // Gentle smile
    final Path smile = Path()
      ..addArc(
        Rect.fromCenter(
          center: Offset(sunCenter.dx, sunCenter.dy + height * 0.032),
          width: width * 0.06,
          height: height * 0.025,
        ),
        0,
        math.pi,
      );
    canvas.drawPath(smile, facePaint);

    // Rolling Hills in the distance
    final Paint hillFar = Paint()
      ..color = const Color(0xFF7E84A3)
      ..style = PaintingStyle.fill;
    final Path farPath = Path()
      ..moveTo(0, height * 0.65)
      ..quadraticBezierTo(width * 0.3, height * 0.58, width * 0.65, height * 0.66)
      ..quadraticBezierTo(width * 0.85, height * 0.70, width, height * 0.64)
      ..lineTo(width, height)
      ..lineTo(0, height)
      ..close();
    canvas.drawPath(farPath, hillFar);

    final Paint hillMid = Paint()
      ..color = const Color(0xFFB5A89E)
      ..style = PaintingStyle.fill;
    final Path midPath = Path()
      ..moveTo(width * 0.35, height * 0.62)
      ..quadraticBezierTo(width * 0.65, height * 0.56, width, height * 0.63)
      ..lineTo(width, height)
      ..lineTo(width * 0.35, height)
      ..close();
    canvas.drawPath(midPath, hillMid);

    // Foreground Hill
    final Paint hillNear = Paint()
      ..color = const Color(0xFF5B617E)
      ..style = PaintingStyle.fill;
    final Path nearPath = Path()
      ..moveTo(0, height * 0.72)
      ..quadraticBezierTo(width * 0.25, height * 0.68, width * 0.5, height * 0.75)
      ..lineTo(width * 0.5, height)
      ..lineTo(0, height)
      ..close();
    canvas.drawPath(nearPath, hillNear);

    // Winding golden path
    final Paint pathPaint = Paint()
      ..color = const Color(0xFFE8DCC4)
      ..style = PaintingStyle.fill;
    final Path roadPath = Path()
      ..moveTo(width * 0.55, height * 0.60)
      ..quadraticBezierTo(width * 0.60, height * 0.70, width * 0.48, height * 0.78)
      ..quadraticBezierTo(width * 0.40, height * 0.86, width * 0.45, height)
      ..lineTo(width * 0.70, height)
      ..quadraticBezierTo(width * 0.75, height * 0.88, width * 0.68, height * 0.76)
      ..quadraticBezierTo(width * 0.65, height * 0.68, width * 0.58, height * 0.60)
      ..close();
    canvas.drawPath(roadPath, pathPaint);

    // Little barren trees / plants
    final Paint treePaint = Paint()
      ..color = const Color(0xFF9093AC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;
    _drawTwig(canvas, Offset(width * 0.15, height * 0.88), 12, treePaint);
    _drawTwig(canvas, Offset(width * 0.28, height * 0.84), 14, treePaint);
  }

  void _drawStar(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;
    final Rect rect = Offset.zero & size;

    final Paint nightPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[Color(0xFF1E2145), Color(0xFF383863)],
      ).createShader(rect);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), nightPaint);

    final Paint starPaint = Paint()
      ..color = const Color(0xFFFFD56B)
      ..style = PaintingStyle.fill;

    _drawBigStar(canvas, Offset(width * 0.5, height * 0.35), width * 0.18, starPaint);

    final Paint lakePaint = Paint()
      ..color = const Color(0xFF4C5B8B)
      ..style = PaintingStyle.fill;
    final Path lake = Path()
      ..moveTo(0, height * 0.7)
      ..quadraticBezierTo(width * 0.5, height * 0.65, width, height * 0.72)
      ..lineTo(width, height)
      ..lineTo(0, height)
      ..close();
    canvas.drawPath(lake, lakePaint);
  }

  void _drawMoon(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;
    final Rect rect = Offset.zero & size;

    final Paint skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[Color(0xFF1B1B3A), Color(0xFF2C2C54)],
      ).createShader(rect);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(8)), skyPaint);

    final Paint moonPaint = Paint()
      ..color = const Color(0xFFFFE6AB)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(width * 0.5, height * 0.35), width * 0.18, moonPaint);
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Paint paint) {
    canvas.drawLine(
      Offset(center.dx - size, center.dy),
      Offset(center.dx + size, center.dy),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - size),
      Offset(center.dx, center.dy + size),
      paint,
    );
  }

  void _drawBigStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final Path path = Path();
    const int points = 8;
    for (int i = 0; i < points * 2; i++) {
      final double r = i.isEven ? radius : radius * 0.45;
      final double angle = (i * math.pi) / points;
      final double x = center.dx + r * math.cos(angle);
      final double y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawTwig(Canvas canvas, Offset root, double height, Paint paint) {
    canvas.drawLine(root, Offset(root.dx, root.dy - height), paint);
    canvas.drawLine(
      Offset(root.dx, root.dy - height * 0.5),
      Offset(root.dx - 4, root.dy - height * 0.75),
      paint,
    );
    canvas.drawLine(
      Offset(root.dx, root.dy - height * 0.6),
      Offset(root.dx + 4, root.dy - height * 0.85),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant TarotIllustrationPainter oldDelegate) {
    return oldDelegate.cardType != cardType;
  }
}
