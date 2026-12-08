import 'dart:math';
import 'package:flutter/material.dart';
import 'package:practice_web/utils/constants.dart';

/// Lightweight, GPU-cached deep-space ambient backdrop.
/// Uses deterministic stars and subtle nebula glows with zero continuous repaint loops.
class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  static final List<_Star> _stars = _generateStars();
  static final List<_Nebula> _nebulae = _generateNebulae();

  static List<_Star> _generateStars() {
    final rng = Random(42);
    return List.generate(48, (i) {
      final depth = i < 24 ? 0.35 : (i < 38 ? 0.65 : 1.0);
      return _Star(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        size: (rng.nextDouble() * 1.4 + 0.6) * depth,
        opacity: 0.18 + rng.nextDouble() * 0.45 * depth,
        hasAccentTint: depth > 0.8 && rng.nextBool(),
        connectable: depth >= 0.65 && i % 2 == 0,
      );
    });
  }

  static List<_Nebula> _generateNebulae() {
    return const [
      _Nebula(x: 0.18, y: 0.22, radius: 420, color: AppColors.primary, alpha: 0.09),
      _Nebula(x: 0.82, y: 0.35, radius: 460, color: AppColors.secondary, alpha: 0.08),
      _Nebula(x: 0.50, y: 0.78, radius: 440, color: AppColors.accent, alpha: 0.06),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        isComplex: true,
        willChange: false,
        painter: _DeepSpacePainter(
          stars: _stars,
          nebulae: _nebulae,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _Star {
  final double x;
  final double y;
  final double size;
  final double opacity;
  final bool hasAccentTint;
  final bool connectable;

  const _Star({
    required this.x,
    required this.y,
    required this.size,
    required this.opacity,
    required this.hasAccentTint,
    required this.connectable,
  });
}

class _Nebula {
  final double x;
  final double y;
  final double radius;
  final Color color;
  final double alpha;

  const _Nebula({
    required this.x,
    required this.y,
    required this.radius,
    required this.color,
    required this.alpha,
  });
}

class _DeepSpacePainter extends CustomPainter {
  final List<_Star> stars;
  final List<_Nebula> nebulae;

  const _DeepSpacePainter({
    required this.stars,
    required this.nebulae,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Subtle radial nebula glows
    final nebulaPaint = Paint()..blendMode = BlendMode.screen;
    for (final nebula in nebulae) {
      final center = Offset(nebula.x * size.width, nebula.y * size.height);
      nebulaPaint.shader = RadialGradient(
        colors: [
          nebula.color.withValues(alpha: nebula.alpha),
          nebula.color.withValues(alpha: nebula.alpha * 0.35),
          Colors.transparent,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: nebula.radius));
      canvas.drawCircle(center, nebula.radius, nebulaPaint);
    }

    // 2. Faint constellation lines between select nearby stars
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    const double maxDist = 170.0;

    for (int i = 0; i < stars.length; i++) {
      final s1 = stars[i];
      if (!s1.connectable) continue;
      final x1 = s1.x * size.width;
      final y1 = s1.y * size.height;

      for (int j = i + 1; j < stars.length; j++) {
        final s2 = stars[j];
        if (!s2.connectable) continue;
        final dx = x1 - s2.x * size.width;
        final dy = y1 - s2.y * size.height;
        final distSq = dx * dx + dy * dy;

        if (distSq < maxDist * maxDist) {
          final dist = sqrt(distSq);
          final alpha = (1.0 - dist / maxDist) * 0.12;
          linePaint.color = AppColors.primary.withValues(alpha: alpha);
          canvas.drawLine(
            Offset(x1, y1),
            Offset(s2.x * size.width, s2.y * size.height),
            linePaint,
          );
        }
      }
    }

    // 3. Crisp stars (no per-star blur filter allocations)
    final starPaint = Paint();
    for (final star in stars) {
      final center = Offset(star.x * size.width, star.y * size.height);
      starPaint.color = (star.hasAccentTint ? AppColors.accent : Colors.white)
          .withValues(alpha: star.opacity);
      canvas.drawCircle(center, star.size, starPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _DeepSpacePainter oldDelegate) => false;
}
