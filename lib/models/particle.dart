import 'dart:ui';

class Particle {
  double angle;
  final double distance;
  final double speed;
  final double size;
  final Color color;
  final int index;
  double currentAngle;

  Particle({
    required this.angle,
    required this.distance,
    required this.speed,
    required this.size,
    required this.color,
    required this.index,
  }) : currentAngle = angle;
}
