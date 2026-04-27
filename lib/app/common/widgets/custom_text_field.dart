import 'package:flutter/material.dart';
import '/path.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.label,

    // optional
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.mandatory = false,
    this.disable = false,
    this.obscureText,
    this.onChanged,
    this.validator,
    this.hintFontSize = 14,
    this.prefixIcon,
    this.suffixIcon,
  });

  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextEditingController controller;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final double? hintFontSize;
  final FocusNode focusNode;
  final String hintText;
  final bool mandatory;
  final bool disable;
  final bool? obscureText;
  final String label;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: FontFamilyConstant.primaryFont.copyWith(
        color: ColorConstant.navyBlue,
        fontSize: ScaleSize.getAdjustedFontSize(context, 12),
      ),
      obscureText: obscureText ?? false,
      textInputAction: textInputAction,
      keyboardType: keyboardType,
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintStyle: FontFamilyConstant.primaryFont.copyWith(
          color: ColorConstant.boulder,
          fontWeight: FontWeight.w400,
          fontSize: ScaleSize.getAdjustedFontSize(context, hintFontSize ?? 14),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstant.redOrange),
          borderRadius: BorderRadius.circular(15),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstant.navyBlue),
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstant.navyBlue),
          borderRadius: BorderRadius.circular(15),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstant.redOrange),
          borderRadius: BorderRadius.circular(15),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        hintText: hintText,
        enabled: !disable,
      ),
    );
  }
}
