import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  static Future<void> requestLocationPermission() async {
    var status = await Permission.location.status;

    if (status.isGranted) {
      // Izin sudah diberikan
      return;
    }

    if (status.isPermanentlyDenied) {
      // Jika permanen, arahkan ke pengaturan karena dialog sistem tidak akan muncul lagi
      await openAppSettings();
    } else {
      // Jika baru pertama kali atau sekadar denied, minta izin seperti biasa
      await Permission.location.request();
    }
  }
}
