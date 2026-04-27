import 'dart:io';
import 'dart:ui' as ui;
import 'dart:math' as math;

class DeviceType {
  // Access the primary FlutterView
  static ui.FlutterView get view => ui.PlatformDispatcher.instance.views.first;

  // Use getters to ensure up-to-date values
  static double get devicePixelRatio => view.devicePixelRatio;
  static ui.Size get size => view.physicalSize;
  static double get width => size.width;
  static double get height => size.height;
  static double get screenWidth => width / devicePixelRatio;
  static double get screenHeight => height / devicePixelRatio;
  static ui.Size get screenSize => ui.Size(screenWidth, screenHeight);

  final bool isTablet, isPhone, isIos, isAndroid, isIphoneX, hasNotch;
  static DeviceType? _device;
  static ui.VoidCallback? _originalOnMetricsChanged;

  DeviceType({
    required this.isTablet,
    required this.isPhone,
    required this.isIos,
    required this.isAndroid,
    required this.isIphoneX,
    required this.hasNotch,
  });

  factory DeviceType.get() {
    if (_device != null) return _device!;

    // Override onMetricsChanged to reset the device info when metrics change
    if (_originalOnMetricsChanged == null) {
      _originalOnMetricsChanged = ui.PlatformDispatcher.instance.onMetricsChanged;
      ui.PlatformDispatcher.instance.onMetricsChanged = () {
        _device = null;
        if (_originalOnMetricsChanged != null) {
          _originalOnMetricsChanged!();
        }
      };
    }

    bool isTablet;
    bool isPhone;
    bool isIos = Platform.isIOS;
    bool isAndroid = Platform.isAndroid;
    bool isIphoneX = false;
    bool hasNotch = false;

    if (devicePixelRatio < 2 && (width >= 1000 || height >= 1000)) {
      isTablet = true;
      isPhone = false;
    } else if (devicePixelRatio == 2 && (width >= 1920 || height >= 1920)) {
      isTablet = true;
      isPhone = false;
    } else {
      isTablet = false;
      isPhone = true;
    }

    // Recalculate for Android Tablet using device inches
    if (isAndroid) {
      final adjustedWidth = _calWidth() / devicePixelRatio;
      final adjustedHeight = _calHeight() / devicePixelRatio;
      final diagonalSizeInches = (math.sqrt(math.pow(adjustedWidth, 2) + math.pow(adjustedHeight, 2))) / _ppi;
      if (diagonalSizeInches >= 7) {
        isTablet = true;
        isPhone = false;
      } else {
        isTablet = false;
        isPhone = true;
      }
    }

    // Check for iPhone models with a notch
    if (isIos &&
        isPhone &&
        (screenHeight == 812 || screenWidth == 812 || screenHeight == 896 || screenWidth == 896 || screenHeight == 844 || screenWidth == 844 || screenHeight == 926 || screenWidth == 926)) {
      isIphoneX = true;
      hasNotch = true;
    }

    if (_hasTopOrBottomPadding()) hasNotch = true;

    return _device = DeviceType(
      isTablet: isTablet,
      isPhone: isPhone,
      isAndroid: isAndroid,
      isIos: isIos,
      isIphoneX: isIphoneX,
      hasNotch: hasNotch,
    );
  }

  static double _calWidth() {
    if (width > height) {
      return width + (view.viewPadding.left + view.viewPadding.right) * width / height;
    }
    return width + view.viewPadding.left + view.viewPadding.right;
  }

  static double _calHeight() {
    return height + view.viewPadding.top + view.viewPadding.bottom;
  }

  static int get _ppi {
    if (Platform.isAndroid) return 160;
    if (Platform.isIOS) return 150;
    return 96;
  }

  static bool _hasTopOrBottomPadding() {
    final padding = view.viewPadding;
    return padding.top > 0 || padding.bottom > 0;
  }
}
