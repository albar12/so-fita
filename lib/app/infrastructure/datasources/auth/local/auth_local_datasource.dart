import '/path.dart';

class AuthLocalDatasource {
  final BaseStorage storage;

  AuthLocalDatasource({required this.storage});

  Future<void> saveActivationCode(String activationCode) async {
    return await storage.setString("activation-code", activationCode);
  }

  Future<String?> getActivationCode() async {
    return await storage.getString("activation-code");
  }

  Future<void> removeActivationCode() async {
    return await storage.remove("activation-code");
  }

  Future<void> saveLimitTime(String limitTime) async {
    return await storage.setString("limit-time", limitTime);
  }

  Future<String?> getLimitTime() async {
    return await storage.getString("limit-time");
  }

  Future<void> removeLimitTime() async {
    return await storage.remove("limit-time");
  }
}
