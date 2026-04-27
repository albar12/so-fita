import 'package:realm/realm.dart';

import '/path.dart';

class AppRealmConfig {
  static Configuration make() {
    return Configuration.local(
      [AuthRealm.schema, TokenRealm.schema],
      schemaVersion: 1,
      migrationCallback: (migration, oldVersion) {
        if (oldVersion < 1) {
          // kosongkan jika hanya menambah field
        }
      },
    );
  }
}
