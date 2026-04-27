import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import '/path.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.isOutlineButton = false,
    this.useGradient = false,
    this.withShadow = false,
    this.isLoading = false,
    this.withIcon = false,
    this.backgroundColor,
    this.gradientColor,
    this.fontSize = 14,
    this.radius = 8,
    this.colorText,
    this.shadows,
    this.height,
    this.border,
    this.onTap,
    this.icon,
  }) : assert(withIcon == false || icon != null, 'Icon cannot be null when withIcon is true.');

  final List<BoxShadow>? shadows;
  final Gradient? gradientColor;
  final Color? backgroundColor;
  final bool isOutlineButton;
  final VoidCallback? onTap;
  final BoxBorder? border;
  final Color? colorText;
  final double? fontSize;
  final bool useGradient;
  final bool withShadow;
  final bool isLoading;
  final double? height;
  final double radius;
  final bool withIcon;
  final String title;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Bounce(
      tilt: false,
      scale: !isLoading ? true : false,
      tapDelay: const Duration(milliseconds: 100),
      duration: const Duration(milliseconds: 100),
      onTap: isLoading ? null : onTap,
      child: Container(
        width: size.width,
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4.0),
        decoration: BoxDecoration(
          color:
              isLoading
                  ? ColorConstant.tealBlue
                  : !useGradient
                  ? backgroundColor ?? ColorConstant.electricViolet
                  : null,
          borderRadius: BorderRadius.circular(radius),
          border: isOutlineButton ? border : null,
          gradient: useGradient && !isLoading ? gradientColor : null,
          boxShadow: withShadow && !isLoading ? shadows : null,
        ),
        child: Center(
          child:
              isLoading
                  ? const CustomLoadingAnimation()
                  : withIcon
                  ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon!,
                      const SizedBox(width: 8),
                      Text(
                        title,
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                          fontWeight: FontWeight.w600,
                          color: colorText ?? ColorConstant.electricViolet,
                        ),
                      ),
                    ],
                  )
                  : Text(
                    title,
                    style: FontFamilyConstant.primaryFont.copyWith(
                      fontSize: ScaleSize.getAdjustedFontSize(context, 12),
                      fontWeight: FontWeight.w600,
                      color: colorText ?? ColorConstant.electricViolet,
                    ),
                  ),
        ),
      ),
    );
  }
}
