import 'package:flutter/material.dart';
import 'dart:math' as math;

import '/path.dart'; // pastikan path ColorConstant kamu benar

class CustomGradientCircle extends StatefulWidget {
  const CustomGradientCircle({super.key});

  @override
  State<CustomGradientCircle> createState() => _CustomGradientCircleState();
}

class _CustomGradientCircleState extends State<CustomGradientCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // kecepatan rotasi
    )..repeat(); // biar muter terus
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
            painter: GradientCirclePainter(rotation: _controller.value * 2 * math.pi),
            size: const Size(150, 150),
          );
        },
      ),
    );
  }
}

class GradientCirclePainter extends CustomPainter {
  final double rotation;

  GradientCirclePainter({this.rotation = 0});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 7.0;
    final rect = Offset.zero & size;

    final gradient = SweepGradient(
      startAngle: 0,
      endAngle: math.pi * 2,
      colors: [
        ColorConstant.navyBlue,
        ColorConstant.darkPurple,
        ColorConstant.scarlet,
        ColorConstant.navyBlue,
        ColorConstant.shadesWhite,
      ],
      stops: const [0.0, 0.5, 0.95, 0.98, 0.99],
      transform: GradientRotation(rotation - math.pi / 2), // animasi rotasi di sini
    );

    final paint =
        Paint()
          ..shader = gradient.createShader(rect)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round;

    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 0, math.pi * 2, false, paint);
  }

  @override
  bool shouldRepaint(covariant GradientCirclePainter oldDelegate) =>
      oldDelegate.rotation != rotation;
}
