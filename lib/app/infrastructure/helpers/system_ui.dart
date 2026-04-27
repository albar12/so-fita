import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/path.dart';

SystemUiOverlayStyle setTransparentSystemUI({
  Color? customNavigationColor,
  Brightness? customStatusBarBrightness,
}) {
  return SystemUiOverlayStyle(
    // status bar
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: customStatusBarBrightness ?? Brightness.light,
    statusBarBrightness: Brightness.light,

    // system navigation bar
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarColor: customNavigationColor ?? ColorConstant.shadesWhite,
  );
}
