import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:butterfly/models/particle.dart';
import 'package:flutter/material.dart';

class LogoPainter extends CustomPainter {
  final double breathAnimation;
  final double particleAnimation;
  final double glowAnimation;
  final double circuitAnimation;
  final Offset? mousePosition;
  final bool isHovering;
  final List<Particle> particles;

  LogoPainter({
    required this.breathAnimation,
    required this.particleAnimation,
    required this.glowAnimation,
    required this.circuitAnimation,
    required this.mousePosition,
    required this.isHovering,
    required this.particles,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2 - 80;
    final center = Offset(cx, cy);

    _drawParticles(canvas, center);

    _drawCircuitLines(canvas, center);

    _drawMainCircle(canvas, center);

    _drawButterfly(canvas, center);

    _drawText(canvas, cx, cy + 200);

    _drawStar(canvas, size.width - 70, size.height - 70);
  }

  void _drawParticles(Canvas canvas, Offset center) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (var particle in particles) {
      particle.currentAngle = particle.angle + particleAnimation * math.pi * 2 * particle.speed;

      var distance = particle.distance;
      var opacity = 0.15 + math.sin(particleAnimation * math.pi * 2 + particle.index) * 0.08;
      var size = particle.size;

      if (isHovering && mousePosition != null) {
        final dx = center.dx + math.cos(particle.currentAngle) * distance - mousePosition!.dx;
        final dy = center.dy + math.sin(particle.currentAngle) * distance - mousePosition!.dy;
        final dist = math.sqrt(dx * dx + dy * dy);

        if (dist < 120) {
          final force = (120 - dist) / 120;
          final pushAngle = math.atan2(
            center.dy + math.sin(particle.currentAngle) * distance - mousePosition!.dy,
            center.dx + math.cos(particle.currentAngle) * distance - mousePosition!.dx,
          );
          distance += math.cos(pushAngle - particle.currentAngle) * force * 60;
          opacity = 0.15 + force * 0.6;
          size = particle.size * (1 + force * 2);
        }
      }

      final x = center.dx + math.cos(particle.currentAngle) * distance;
      final y = center.dy + math.sin(particle.currentAngle) * distance;

      paint.color = particle.color.withValues(alpha: opacity);
      canvas.drawCircle(Offset(x, y), size, paint);
    }
  }

  void _drawCircuitLines(Canvas canvas, Offset center) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    for (int i = 0; i < 8; i++) {
      final y = center.dy - 100 + i * 25;
      final leftX = center.dx - 250;
      final rightX = center.dx + 250;
      final pulse = math.sin(circuitAnimation * math.pi * 2 + i * 0.3) * 0.5 + 0.5;
      paint.color = const Color(0xFF00d4ff).withValues(alpha: 0.15 + pulse * 0.15);
      canvas.drawLine(Offset(leftX, y), Offset(leftX + 60, y), paint);
      canvas.drawLine(Offset(rightX - 60, y), Offset(rightX, y), paint);
      final nodePaint = Paint()
        ..style = PaintingStyle.fill
        ..color = const Color(0xFF00d4ff).withValues(alpha: 0.3 + pulse * 0.3);
      canvas.drawCircle(Offset(leftX + 15, y), 2, nodePaint);
      canvas.drawCircle(Offset(leftX + 45, y), 2, nodePaint);
      canvas.drawCircle(Offset(rightX - 15, y), 2, nodePaint);
      canvas.drawCircle(Offset(rightX - 45, y), 2, nodePaint);
    }

    for (int i = 0; i < 3; i++) {
      final x1 = center.dx - 250 + 30 * i;
      final x2 = center.dx + 250 - 30 * i;

      paint.color = const Color(0xFF00d4ff).withValues(alpha: 0.1);
      canvas.drawLine(Offset(x1, center.dy - 100), Offset(x1, center.dy + 80), paint);
      canvas.drawLine(Offset(x2, center.dy - 100), Offset(x2, center.dy + 80), paint);
    }
  }

  void _drawMainCircle(Canvas canvas, Offset center) {
    final scale = 1.0 + breathAnimation * 0.025;
    final radius = 145.0 * scale;

    for (int i = 3; i > 0; i--) {
      final glowPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = const Color(0xFF4ec4d4).withValues(alpha: 0.08 * i)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12.0 * i);
      canvas.drawCircle(center, radius + i * 3, glowPaint);
    }

    final circlePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..color = const Color(0xFF4ec4d4).withValues(alpha: 0.85)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1);
    canvas.drawCircle(center, radius, circlePaint);
  }

  void _drawButterfly(Canvas canvas, Offset center) {
    var rotationY = math.sin(particleAnimation * math.pi * 2) * 0.15;
    var rotationX = math.cos(particleAnimation * math.pi * 2) * 0.08;

    canvas.save();
    canvas.translate(center.dx, center.dy);

    if (isHovering && mousePosition != null) {
      final localMouse = Offset(mousePosition!.dx - center.dx, mousePosition!.dy - center.dy);

      final dx = localMouse.dx / 150;
      final dy = localMouse.dy / 150;
      final dist = math.sqrt(dx * dx + dy * dy);

      if (dist < 1.5) {
        rotationY += dx * 0.6;
        rotationX -= dy * 0.4;
      }
    }
    final transform = Matrix4.identity()
      ..setEntry(3, 2, 0.003)
      ..rotateY(rotationY)
      ..rotateX(rotationX);
    canvas.transform(transform.storage);

    _drawWing(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..cubicTo(-55, -85, -110, -75, -95, -25)
        ..cubicTo(-85, -8, -45, 0, 0, 0),
      Path()
        ..moveTo(-12, -8)
        ..cubicTo(-42, -58, -80, -58, -85, -28)
        ..cubicTo(-78, -15, -48, -8, -12, -8),
      [const Color(0xFFb89de8), const Color(0xFF9b7bd8), const Color(0xFF7a5fc0)],
      const Color(0xFF9080d0),
      -45,
      -45,
    );

    _drawWing(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..cubicTo(55, -85, 110, -75, 95, -25)
        ..cubicTo(85, -8, 45, 0, 0, 0),
      Path()
        ..moveTo(12, -8)
        ..cubicTo(42, -58, 80, -58, 85, -28)
        ..cubicTo(78, -15, 48, -8, 12, -8),
      [const Color(0xFF7de4e4), const Color(0xFF5dd4d4), const Color(0xFF4ec4d4)],
      const Color(0xFF70d4d4),
      45,
      -45,
    );

    _drawWing(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..cubicTo(-50, 22, -90, 55, -80, 85)
        ..cubicTo(-65, 95, -38, 75, 0, 0),
      Path()
        ..moveTo(-12, 8)
        ..cubicTo(-38, 28, -68, 55, -68, 68)
        ..cubicTo(-58, 75, -32, 55, -12, 8),
      [const Color(0xFF9878c8), const Color(0xFF8a6dc8), const Color(0xFF7a5db8)],
      const Color(0xFF8068b8),
      -45,
      45,
    );

    _drawWing(
      canvas,
      Path()
        ..moveTo(0, 0)
        ..cubicTo(50, 22, 90, 55, 80, 85)
        ..cubicTo(65, 95, 38, 75, 0, 0),
      Path()
        ..moveTo(12, 8)
        ..cubicTo(38, 28, 68, 55, 68, 68)
        ..cubicTo(58, 75, 32, 55, 12, 8),
      [const Color(0xFF6dd4d4), const Color(0xFF4dc4d4), const Color(0xFF3db4c4)],
      const Color(0xFF60c4c4),
      45,
      45,
    );

    final bodyGradient = ui.Gradient.linear(const Offset(0, -32), const Offset(0, 32), [
      const Color(0xFF2a2a3e),
      const Color(0xFF0f0f1e),
    ]);

    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 16, height: 65), Paint()..shader = bodyGradient);

    canvas.drawOval(
      Rect.fromCenter(center: const Offset(-2, -8), width: 9, height: 28),
      Paint()..color = const Color(0xFF3a3a4e).withValues(alpha: 0.6),
    );

    final glowIntensity = 0.2 + glowAnimation * 0.15;

    canvas.drawCircle(
      const Offset(-50, -45),
      28,
      Paint()
        ..color = const Color(0xFF9b7bd8).withValues(alpha: glowIntensity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30),
    );

    canvas.drawCircle(
      const Offset(50, -45),
      28,
      Paint()
        ..color = const Color(0xFF5dd4d4).withValues(alpha: glowIntensity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30),
    );

    canvas.restore();
  }

  void _drawWing(
    Canvas canvas,
    Path mainPath,
    Path innerPath,
    List<Color> colors,
    Color innerColor,
    double glowX,
    double glowY,
  ) {
    final gradient = ui.Gradient.radial(Offset(glowX * 0.6, glowY * 0.6), 70, [
      colors[0],
      colors.length > 1 ? colors[colors.length - 1] : colors[0],
    ]);

    canvas.drawPath(mainPath, Paint()..shader = gradient);
    canvas.drawPath(innerPath, Paint()..color = innerColor.withValues(alpha: 0.5));
  }

  void _drawText(Canvas canvas, double cx, double cy) {
    final flutterSpan = TextSpan(
      text: 'Flutter',
      style: TextStyle(
        fontSize: 60,
        fontWeight: FontWeight.w900,
        letterSpacing: -2,
        foreground: Paint()
          ..shader = ui.Gradient.linear(Offset(cx - 180, cy), Offset(cx - 30, cy), [
            const Color(0xFF5a8fd4),
            const Color(0xFF4070b4),
          ]),
        shadows: [Shadow(color: const Color(0xFF4070b4).withValues(alpha: 0.3), blurRadius: 12)],
      ),
    );

    final flutterPainter = TextPainter(text: flutterSpan, textDirection: TextDirection.ltr);
    flutterPainter.layout();
    flutterPainter.paint(canvas, Offset(cx - 165, cy - 40));
    final viewsSpan = TextSpan(
      text: 'Views',
      style: const TextStyle(fontSize: 60, fontWeight: FontWeight.w300, letterSpacing: -2, color: Color(0xFF888898)),
    );

    final viewsPainter = TextPainter(text: viewsSpan, textDirection: TextDirection.ltr);
    viewsPainter.layout();
    viewsPainter.paint(canvas, Offset(cx + 20, cy - 40));
  }

  void _drawStar(Canvas canvas, double x, double y) {
    final rotation = breathAnimation * math.pi * 0.5;

    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(rotation);

    final path = Path();
    for (int i = 0; i < 8; i++) {
      final radius = i.isEven ? 20.0 : 8.0;
      final angle = (i * math.pi / 4) - math.pi / 2;
      final px = math.cos(angle) * radius;
      final py = math.sin(angle) * radius;

      if (i == 0) {
        path.moveTo(px, py);
      } else {
        path.lineTo(px, py);
      }
    }
    path.close();

    final glowOpacity = 0.25 + glowAnimation * 0.2;

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFb0b0cc).withValues(alpha: glowOpacity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
    );

    canvas.drawPath(path, Paint()..color = const Color(0xFF909099).withValues(alpha: 0.7));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant LogoPainter oldDelegate) => true;
}
