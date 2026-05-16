import 'dart:math' as math;
import 'package:flutter/material.dart';

class LoadingAnimation extends StatefulWidget {
  const LoadingAnimation({super.key});

  @override
  State<LoadingAnimation> createState() => _LoadingAnimationState();
}

class _LoadingAnimationState extends State<LoadingAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _LoadingPainter(_controller.value),
            size: const Size(60, 24),
          );
        },
      ),
    );
  }
}

class _LoadingPainter extends CustomPainter {
  final double progress;

  _LoadingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = 6.0;
    final maxOffset = 12.0;

    // Vibe Colors (matching branding)
    final cyanColor = const Color(0xFF25F4EE);
    final pinkColor = const Color(0xFFFF2D55);

    // Calculate positions
    // Dot 1 (Cyan): moves left (-maxOffset) -> right (maxOffset) -> left
    // Dot 2 (Pink): moves right (maxOffset) -> left (-maxOffset) -> right

    // We'll use a sine wave for position to make it smooth
    final double offset1 = math.sin(progress * 2 * math.pi) * maxOffset;
    final double offset2 = -offset1;

    // Depth effect: scale up when moving across the center
    // We use cosine to have max scale and min scale at the center (crossing points)
    final double scale1 = 1.0 + 0.5 * math.cos(progress * 2 * math.pi).abs();
    final double scale2 =
        1.0 + 0.5 * (1 - math.cos(progress * 2 * math.pi).abs());

    // Paint Dot 1 (Cyan)
    final paint1 = Paint()..color = cyanColor.withValues(alpha: 0.8);
    canvas.drawCircle(center + Offset(offset1, 0), radius * scale1, paint1);

    // Paint Dot 2 (Pink)
    final paint2 = Paint()
      ..color = pinkColor.withValues(alpha: 0.8)
      ..blendMode = BlendMode.screen;
    canvas.drawCircle(center + Offset(offset2, 0), radius * scale2, paint2);
  }

  @override
  bool shouldRepaint(covariant _LoadingPainter oldDelegate) => true;
}
