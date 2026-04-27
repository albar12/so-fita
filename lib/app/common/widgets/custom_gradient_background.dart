import 'package:flutter/material.dart';
import '/path.dart';

class CustomGradientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;
  final List<double>? stops;

  const CustomGradientBackground({
    super.key,
    required this.child,
    this.colors,
    this.stops = const [0.26, 0.26, 0.0],
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors ?? ColorConstant.gradientColorsScreen,
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          // stops: stops,
        ),
      ),
      child: child,
    );
  }
}
