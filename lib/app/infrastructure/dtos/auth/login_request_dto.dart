class LoginRequestDto {
  final String email;
  final String password;
  final String deviceId;
  final String tokenFCM;
  final String versionApk;

  LoginRequestDto({
    required this.email,
    required this.password,
    required this.deviceId,
    required this.tokenFCM,
    required this.versionApk,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'device_id': deviceId,
      'token_fcm': tokenFCM,
      'version_apk': versionApk,
    };
  }
}
