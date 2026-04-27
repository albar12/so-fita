import 'package:realm/realm.dart';

part 'auth_realm.realm.dart';

@RealmModel()
abstract class _TokenRealm {
  @PrimaryKey()
  late String token;
  late String refreshToken;
}

@RealmModel()
abstract class _AuthRealm {
  @PrimaryKey()
  late int id;
  late String nama;
  late String email;
  late String? nik;
  late String jabatan;
  late String? profilePicture;
  late String? suratTugas;
  late String? signature;
  late bool? validImage;
  late int? spId;
  late int? vendorId;
  late bool? isLogin;
  late _TokenRealm? token;
}
