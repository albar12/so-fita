import 'package:realm/realm.dart';

import '/path.dart';

class AppDatabase {
  final AuthDao authDao;
  AppDatabase(Realm realm) : authDao = AuthDao(realm);
}
