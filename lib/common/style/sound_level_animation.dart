import 'dart:math';

import 'package:flutter/material.dart';

class SoundLevelAnimation extends StatefulWidget {
  final Color color;

  const SoundLevelAnimation({super.key, required this.color});

  @override
  State<SoundLevelAnimation> createState() => _SoundLevelAnimationState();
}

class _SoundLevelAnimationState extends State<SoundLevelAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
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
          painter: _BarsPainter(color: widget.color, random: _random),
        );
      },
    );
  }
}

class _BarsPainter extends CustomPainter {
  final Color color;
  final Random random;

  _BarsPainter({required this.color, required this.random});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final barCount = 15;
    final barWidth = size.width / barCount;

    for (int i = 0; i < barCount; i++) {
      final barHeight = random.nextDouble() * size.height * 0.5;
      final dx = i * barWidth;
      final rect = Rect.fromLTWH(
        dx,
        size.height - barHeight,
        barWidth * 0.6,
        barHeight,
      );
      canvas.drawRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
