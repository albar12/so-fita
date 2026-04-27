import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logger/logger.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '/path.dart';

/// Logger ini digunakan untuk menyimpan log dari aplikasi
var logger = Logger(printer: PrefixPrinter(PrettyPrinter(colors: false)));
void customErrorLog(String message) {
  logger.e(message);
}

void customWarningLog(String message) {
  logger.w(message);
}

void customInfoLog(String message) {
  logger.i(message);
}

void customSentryLog(Object e, StackTrace stackTrace) async {
  // var storage = di.get<BaseStorage>();
  final storage = BaseStorage(storage: const FlutterSecureStorage());
  var id = await storage.getInt('id');
  var nama = await storage.getString('nama');
  var email = await storage.getString('email');
  Sentry.configureScope((scope) {
    scope.setUser(SentryUser(id: id.toString(), name: nama, email: email));
    scope.setTag(id.toString(), email ?? '');
  });
  await Sentry.captureException(e, stackTrace: stackTrace);
}
