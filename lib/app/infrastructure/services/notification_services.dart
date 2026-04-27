import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:awesome_notifications_fcm/awesome_notifications_fcm.dart';
import 'package:awesome_notifications/awesome_notifications.dart' as awesome;
import 'package:flutter/material.dart';
import '/path.dart';

class NotificationServices {
  static Future<void> initialize() async {
    // Inisialisasi awesome notifications
    await AwesomeNotifications().initialize('resource://drawable/ic_launcher', [
      NotificationChannel(
        channelKey: 'basic_channel',
        channelName: 'Notifikasi Umum',
        channelDescription: 'Menampilkan notifikasi biasa',
        defaultColor: ColorConstant.royallightBlue,
        ledColor: ColorConstant.shadesWhite,
        importance: NotificationImportance.High,
        channelShowBadge: true,
      ),
    ], debug: true);

    // Minta izin notifikasi
    await AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });

    // Inisialisasi FCM
    await AwesomeNotificationsFcm().initialize(
      onFcmTokenHandle: _onFcmTokenHandle,
      onFcmSilentDataHandle: NotificationServices.mySilentDataHandler,
      onNativeTokenHandle: _onNativeTokenHandle,
      debug: true,
    );

    // Optional: listener jika notifikasi di-tap saat app hidup
    AwesomeNotifications().setListeners(onActionReceivedMethod: _onActionReceivedMethod);
  }

  static Future<void> _onFcmTokenHandle(String token) async {
    debugPrint('🔑 FCM Token: $token');
    final storage = di.get<BaseStorage>();
    var tokenFCM = await storage.getString("tokenFCM");
    if (tokenFCM == null || (tokenFCM != token)) {
      storage.setString("tokenFCM", token);
    }
    // Simpan token ini ke server kamu jika perlu
  }

  static Future<void> _onNativeTokenHandle(String token) async {
    debugPrint('🧬 Native Token: $token');
  }

  // Harus static atau top-level untuk background silent handler
  @pragma('vm:entry-point')
  static Future<void> mySilentDataHandler(FcmSilentData silentData) async {
    debugPrint('📩 Silent Data Masuk: ${silentData.data}');
    debugPrint('📩 cek Data Masuk: ${silentData.data?['data']}');

    if (silentData.createdLifeCycle != NotificationLifeCycle.Foreground) {
      // Buat notifikasi jika app di background atau ditutup
      await AwesomeNotifications().createNotification(
        content: awesome.NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: 'basic_channel',
          title: silentData.data?['title'] ?? 'Notifikasi Baru',
          body: silentData.data?['body'] ?? 'Isi tidak tersedia',
          notificationLayout: NotificationLayout.Default,
          payload: {"data": silentData.data?['data'] ?? ""},
        ),
      );
    }
  }

  static Future<void> _onActionReceivedMethod(ReceivedAction receivedAction) async {
    debugPrint("📲 Notifikasi diklik: ${receivedAction.title}");

    handleNotificationAction(receivedAction);
    // Arahkan ke halaman tertentu jika ingin
  }

  static void handleNotificationAction(ReceivedAction receivedAction) {
    Future.delayed(const Duration(milliseconds: 500), () {});
  }
}
