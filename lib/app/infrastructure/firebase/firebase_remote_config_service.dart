import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import '/path.dart';

class FirebaseRemoteConfigService {
  final FirebaseRemoteConfig _firebaseRemoteConfig;

  FirebaseRemoteConfigService(this._firebaseRemoteConfig);

  // set defaults
  Future<void> _setDefaults() async {
    // set default value of remote config
    await _firebaseRemoteConfig.setDefaults(const {
      FirebaseRemoteConfigKey.version: "1.0.0",
      FirebaseRemoteConfigKey.syncTime: 30,
    });
  }

  // remote config get latest version & build number
  String get version => _firebaseRemoteConfig.getString(FirebaseRemoteConfigKey.version);

  int get syncTime => _firebaseRemoteConfig.getInt(FirebaseRemoteConfigKey.syncTime);

  String get ota => _firebaseRemoteConfig.getString(FirebaseRemoteConfigKey.ota);

  // set config settings
  Future<void> _setRemoteConfigSettings() async {
    // remote config set config settings
    // config settings digunakan untuk mengatur fetch timeout dan minimum fetch interval
    await _firebaseRemoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 5),
        minimumFetchInterval: const Duration(minutes: 5),
      ),
    );
  }

  // fetch and activate remote config
  Future<void> fetchAndActivate() async {
    // fetch and activate remote config
    await _firebaseRemoteConfig.fetchAndActivate();
  }

  // initialize
  Future<void> initialize() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      final hasConnection = connectivityResult.contains(ConnectivityResult.none);
      if (!hasConnection) {
        await _setDefaults();
        await _setRemoteConfigSettings();
        await fetchAndActivate();
      }
    } catch (e, stackTrace) {
      customErrorLog(e.toString());
      customSentryLog(e, stackTrace);
    }
  }
}
