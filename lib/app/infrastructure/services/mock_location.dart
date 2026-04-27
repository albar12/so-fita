import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '/path.dart';

class MockLocation {
  const MockLocation();
  static const _methodChannelAndroid = MethodChannel('com.example.stok_opname');
  static const _methodChannelIOS = MethodChannel('com.example.stok_opname');

  Future<String?> getAndroidId() async {
    final isAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    try {
      if (isAndroid) {
        return await _methodChannelAndroid.invokeMethod<String>('isMockLocation');
      } else {
        return null;
      }
    } on PlatformException catch (e, stackTrace) {
      customErrorLog("Error platform exception from mock location android: ${e.message}");
      customSentryLog(e, stackTrace);
      rethrow;
    }
  }

  Future<String?> getIosId() async {
    final isIOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    try {
      if (isIOS) {
        final result = await _methodChannelIOS.invokeMethod<String>('isMockLocation');
        return result;
      } else {
        return null;
      }
    } on PlatformException catch (e, stackTrace) {
      customErrorLog("Error platform exception from mock location ios: ${e.message}");
      customSentryLog(e, stackTrace);
      rethrow;
    }
  }
}
