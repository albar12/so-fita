/// --- [RouteKeys]
///
/// class [RouteKeys] digunakan untuk menyimpan routes dan akan diberikan ke root class di [ProfesiApotekerApp] dalam file `app.dart`
/// class ini hanya berisikan variable static yang bertipe [String] dengan nama routes pada class tersebut
///
class RouteKeys {
  // urutan berdasarkan flow aplikasi
  static const String splash = '/';
  static const String introduction = '/introduction';
  static const String auth = '/auth';
  static const String forgotPassword = '/forgotPassword';
  static const String root = '/root';
  static const String sync = '/sync';
}
