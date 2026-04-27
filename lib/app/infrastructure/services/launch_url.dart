import 'package:flutter/foundation.dart';
import '/path.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherUrl {
  static Future openAndLaunchUrl(String url, context) async {
    try {
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $url';
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print(e);
      }
      customSentryLog(e, stackTrace);
      snackbarError(message: "Gagal Membuka Link, silahkan coba lagi", context: context);
    }
  }
}
