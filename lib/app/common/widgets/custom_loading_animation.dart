import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:flutter/material.dart';
import '/path.dart';

class CustomLoadingAnimation extends StatelessWidget {
  const CustomLoadingAnimation({
    super.key,
    this.sizeLoading = 24,
    this.colorLoading,
  });

  final Color? colorLoading;
  final double sizeLoading;

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.inkDrop(
      color: colorLoading ?? ColorConstant.shadesWhite,
      size: sizeLoading,
    );
  }
}
