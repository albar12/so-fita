import 'package:toastification/toastification.dart';
import 'package:flutter/material.dart';
import '/path.dart';

snackbarError({String? title, required BuildContext context, required String message}) {
  final orientation = MediaQuery.of(context).orientation;
  toastification.show(
    type: ToastificationType.error,
    style: ToastificationStyle.flatColored,
    autoCloseDuration: const Duration(seconds: 3),
    title: Text(
      title ?? "Oops! Terjadi kesalahan.",
      style: FontFamilyConstant.primaryFont.copyWith(
        color: ColorConstant.redOrange,
        fontWeight: FontWeight.w600,
        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
      ),
    ),
    // you can also use RichText widget for title and description parameters
    description: Text(
      message,
      style: FontFamilyConstant.primaryFont.copyWith(
        color: ColorConstant.redOrange,
        fontWeight: FontWeight.w600,
        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
      ),
    ),
    alignment: orientation == Orientation.landscape ? Alignment.bottomRight : Alignment.topRight,
    animationDuration: const Duration(milliseconds: 300),
    direction: TextDirection.ltr,
    animationBuilder: (context, animation, alignment, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    borderSide: BorderSide(color: ColorConstant.redOrange, width: 2),
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    foregroundColor: ColorConstant.redOrange,
    borderRadius: BorderRadius.circular(12),
    icon: const Icon(Icons.warning_sharp),
    primaryColor: ColorConstant.redOrange,
    boxShadow: const [
      BoxShadow(color: Color(0x07000000), blurRadius: 16, offset: Offset(0, 16), spreadRadius: 0),
    ],
    showProgressBar: true,
    closeOnClick: true,
    pauseOnHover: false,
    progressBarTheme: ProgressIndicatorThemeData(
      color: ColorConstant.redOrange,
      linearTrackColor: ColorConstant.mercury,
    ),
    dragToClose: true,
    applyBlurEffect: false,
  );
}

snackbarSuccess({
  String? title,
  required String message,
  required BuildContext context,
  Color? backgroundColor,
}) {
  final orientation = MediaQuery.of(context).orientation;
  toastification.show(
    type: ToastificationType.success,
    style: ToastificationStyle.flatColored,
    autoCloseDuration: const Duration(seconds: 3),
    title: Text(
      title ?? "Success",
      style: FontFamilyConstant.primaryFont.copyWith(
        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
        fontWeight: FontWeight.w600,
        color: ColorConstant.oceanGreen,
      ),
    ),
    // you can also use RichText widget for title and description parameters
    description: Text(
      message,
      style: FontFamilyConstant.primaryFont.copyWith(
        fontSize: ScaleSize.getAdjustedFontSize(context, 14),
        fontWeight: FontWeight.w600,
        color: ColorConstant.oceanGreen,
      ),
    ),
    alignment: orientation == Orientation.landscape ? Alignment.bottomRight : Alignment.topRight,
    direction: TextDirection.ltr,
    animationDuration: const Duration(milliseconds: 300),
    animationBuilder: (context, animation, alignment, child) {
      return FadeTransition(opacity: animation, child: child);
    },
    icon: const Icon(Icons.check),
    backgroundColor: ColorConstant.oceanGreen,
    foregroundColor: ColorConstant.oceanGreen,
    borderSide: BorderSide(color: ColorConstant.oceanGreen, width: 2),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(color: Color(0x07000000), blurRadius: 16, offset: Offset(0, 16), spreadRadius: 0),
    ],
    showProgressBar: true,
    closeOnClick: true,
    pauseOnHover: false,
    progressBarTheme: ProgressIndicatorThemeData(
      color: ColorConstant.oceanGreen,
      linearTrackColor: ColorConstant.mercury,
    ),
    dragToClose: true,
    applyBlurEffect: false,
  );
}
