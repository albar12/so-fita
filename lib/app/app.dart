import 'package:loader_overlay/loader_overlay.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toastification/toastification.dart';
import 'package:flutter/material.dart';
import '/path.dart';
import 'dart:io';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      config: const ToastificationConfig(animationDuration: Duration(milliseconds: 500)),
      child: GlobalLoaderOverlay(
        child: MaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          routes: AppRoutes.routes,
          initialRoute: RouteKeys.splash,
        ),
      ),
    );
  }

  Future<void> getDeviceIdByPlatform() async {
    /// get device id using [DeviceIDServices]
    const deviceId = DeviceIDServices();
    final storage = di.get<BaseStorage>();

    if (Platform.isAndroid) {
      // get device id for android
      // device id will change if user reset device
      var responseAndroidId = await deviceId.getAndroidId();
      customInfoLog('Device ID: $responseAndroidId');

      // if device id is null, return warning log
      if (responseAndroidId == null) {
        customWarningLog('Device ID not found.');
        return;
      }

      // if device id is not null, save to storage
      storage.setString("device-id", responseAndroidId);
    } else if (Platform.isIOS) {
      // get device id for ios
      // device id will change if user reset device or uninstall app
      var responseIosBundleId = await deviceId.getIosId();
      customInfoLog('Device ID: $responseIosBundleId');

      // if device id is null, return warning log
      if (responseIosBundleId == null) {
        customWarningLog('Device ID not found.');
        return;
      }

      // if device id is not null, save to storage
      storage.setString("device-id", responseIosBundleId);
    } else {
      customWarningLog('Device not supported or Device ID not found.');
    }
  }

  Future<void> requestLocationPermission() async {
    var status = await Permission.location.status;
    if (status.isDenied || status.isPermanentlyDenied) {
      await Permission.location.request();
    }
  }

  @override
  void initState() {
    super.initState();
    getDeviceIdByPlatform();
    requestLocationPermission();
    // startOTA();
  }
}
