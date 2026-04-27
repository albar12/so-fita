import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/path.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  initDependencies();

  var timezone = await const TimeZonLocalService().getTimeZone();
  var storage = di.get<BaseStorage>();
  await storage.setString("timezone", timezone ?? "");

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  runApp(
    MaterialApp(navigatorKey: navigatorKey, debugShowCheckedModeBanner: false, home: const App()),
  );
}
