import 'package:realm/realm.dart';

import '/path.dart';

class AuthDao {
  final Realm realm;

  AuthDao(this.realm);

  List<AuthRealm> getAll() => realm.all<AuthRealm>().toList();

  AuthRealm? getData(int id) {
    var result = realm.query<AuthRealm>("id == \$0", [id]).firstOrNull;
    return result;
  }

  void insert(AuthRealm data) {
    realm.write(() => realm.add(data));
  }

  void update(AuthRealm data) {
    realm.write(() => realm.add(data, update: true));
  }

  void delete(AuthRealm data) {
    realm.write(() => realm.delete(data));
  }

  void clearAll() {
    realm.write(() => realm.deleteAll<AuthRealm>());
  }
}
