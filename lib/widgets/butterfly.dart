import 'dart:math' as math;

import 'package:butterfly/models/particle.dart';
import 'package:butterfly/painters/logo.dart';
import 'package:flutter/material.dart';

class FlutterViewsLogo extends StatefulWidget {
  const FlutterViewsLogo({super.key});

  @override
  State<FlutterViewsLogo> createState() => _FlutterViewsLogoState();
}

class _FlutterViewsLogoState extends State<FlutterViewsLogo> with TickerProviderStateMixin {
  late AnimationController _breathController;
  late AnimationController _particleController;
  late AnimationController _glowController;
  late AnimationController _circuitController;

  Offset? _mousePosition;
  bool _isHovering = false;
  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();

    _breathController = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000))
      ..repeat(reverse: true);

    _particleController = AnimationController(vsync: this, duration: const Duration(milliseconds: 8000))..repeat();

    _glowController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat(reverse: true);

    _circuitController = AnimationController(vsync: this, duration: const Duration(milliseconds: 5000))..repeat();

    _initializeParticles();
  }

  void _initializeParticles() {
    for (int i = 0; i < 60; i++) {
      _particles.add(
        Particle(
          angle: (i / 60) * math.pi * 2,
          distance: 160 + (i % 4) * 25,
          speed: 0.15 + (i % 3) * 0.05,
          size: 1.0 + (i % 3) * 0.5,
          color: i % 2 == 0 ? const Color(0xFF8b6fc8) : const Color(0xFF4dc4d4),
          index: i,
        ),
      );
    }
  }

  @override
  void dispose() {
    _breathController.dispose();
    _particleController.dispose();
    _glowController.dispose();
    _circuitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          _isHovering = true;
          _mousePosition = details.localPosition;
        });
      },
      onPanUpdate: (details) {
        setState(() {
          _isHovering = true;
          _mousePosition = details.localPosition;
        });
      },
      onPanEnd: (_) {
        setState(() {
          _isHovering = false;
          _mousePosition = null;
        });
      },
      onTapDown: (details) {
        setState(() {
          _isHovering = true;
          _mousePosition = details.localPosition;
        });
      },
      onTapUp: (_) {
        setState(() {
          _isHovering = false;
          _mousePosition = null;
        });
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovering = true),
        onExit: (_) => setState(() {
          _isHovering = false;
          _mousePosition = null;
        }),
        onHover: (event) {
          setState(() {
            final RenderBox? box = context.findRenderObject() as RenderBox?;
            if (box != null) {
              _mousePosition = box.globalToLocal(event.position);
            }
          });
        },
        child: SizedBox(
          width: 800,
          height: 900,
          child: AnimatedBuilder(
            animation: Listenable.merge([_breathController, _particleController, _glowController, _circuitController]),
            builder: (context, child) {
              return CustomPaint(
                painter: LogoPainter(
                  breathAnimation: _breathController.value,
                  particleAnimation: _particleController.value,
                  glowAnimation: _glowController.value,
                  circuitAnimation: _circuitController.value,
                  mousePosition: _mousePosition,
                  isHovering: _isHovering,
                  particles: _particles,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
