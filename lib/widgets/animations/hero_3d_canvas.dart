import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'hero_3d_canvas_stub.dart'
    if (dart.library.js_interop) 'hero_3d_canvas_web.dart';
import '../../core/theme/app_theme.dart';
import 'dart:math' as math;

/// Interactive 3D Hero Environment.
/// Uses Three.js WebGL on Flutter Web with a smooth Flutter CustomPainter
/// geometric fallback when WebGL is unavailable or in reduced-motion/test mode.
class Hero3DCanvas extends StatelessWidget {
  final double scrollProgress;
  final bool compact;
  final double pointerX;
  final double pointerY;

  const Hero3DCanvas({
    super.key,
    this.scrollProgress = 0.0,
    this.compact = false,
    this.pointerX = 0.0,
    this.pointerY = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const _Fallback3DBackdrop(),
            Positioned.fill(
              child: buildHero3DWebView(
                scrollProgress: scrollProgress,
                compact: compact,
                pointerX: pointerX,
                pointerY: pointerY,
              ),
            ),
          ],
        ),
      );
    }
    return const _Fallback3DBackdrop();
  }
}

class _Fallback3DBackdrop extends StatefulWidget {
  const _Fallback3DBackdrop();

  @override
  State<_Fallback3DBackdrop> createState() => _Fallback3DBackdropState();
}

class _Fallback3DBackdropState extends State<_Fallback3DBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _StudioGridPainter(_controller.value),
          child: const SizedBox.expand(),
        );
      },
    );
  }
}

class _StudioGridPainter extends CustomPainter {
  final double progress;
  _StudioGridPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = AppColors.bg;
    canvas.drawRect(Offset.zero & size, bgPaint);

    // Subtle atmospheric radial lime glow behind the 3D showcase area
    final glowCenter = Offset(size.width * 0.72, size.height * 0.45);
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.accent.withValues(alpha: 0.085),
          AppColors.accent.withValues(alpha: 0.02),
          Colors.transparent,
        ],
        stops: const [0.0, 0.42, 1.0],
      ).createShader(Rect.fromCircle(center: glowCenter, radius: size.width * 0.55));
    canvas.drawRect(Offset.zero & size, glowPaint);

    final ringPaint = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.035)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final cx = size.width * 0.72;
    final cy = size.height * 0.48;
    final angle = progress * math.pi * 2;
    for (int i = 0; i < 3; i++) {
      final r = (size.shortestSide * 0.22) + i * 58;
      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(angle * (i.isEven ? 1 : -0.6));
      canvas.scale(1.0, 0.55 + i * 0.12);
      canvas.drawCircle(Offset.zero, r, ringPaint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_StudioGridPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
