import 'package:flutter/material.dart';

class ScaleSize {
  static double getAdjustedFontSize(BuildContext context, double baseFontSize) {
    double scaleFactor = MediaQuery.of(context).textScaleFactor;
    if (scaleFactor <= 1.0) {
      return baseFontSize;
    } else if (scaleFactor <= 1.2) {
      return baseFontSize - 1;
    } else if (scaleFactor <= 1.5) {
      return baseFontSize - 6;
    } else {
      return baseFontSize - 3;
    }
  }
}
