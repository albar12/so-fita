class AuthModel {
  final int id;
  final String nama;
  final String email;
  final String? nik;
  final String jabatan;
  late String? profilePicture;
  final String? suratTugas;
  late String? signature;
  final bool? validImage;
  final int? spId;
  final int? vendorId;
  final bool? isLogin;
  late Token token;

  AuthModel({
    required this.id,
    required this.nama,
    required this.email,
    this.nik,
    required this.jabatan,
    this.profilePicture,
    this.suratTugas,
    this.signature,
    this.validImage,
    this.spId,
    this.vendorId,
    this.isLogin,
    required this.token,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['id'],
      nama: json['nama'],
      email: json['email'],
      nik: json['nik'],
      jabatan: json['jabatan'],
      profilePicture: json['profile_picture'],
      suratTugas: json['surat_tugas'],
      signature: json['foto_ttd'],
      validImage: json['valid_image'],
      spId: int.parse(json['sp_id'].toString()),
      vendorId: int.parse(json['vendor_id'].toString()),
      token: Token.fromJson(json['token']),
    );
  }

  @override
  String toString() {
    return '''
      Auth Model {
        id: $id,
        nama: $nama,
        email: $email
        nik: $nik
        jabatan: $jabatan
        profilePicture: $profilePicture
        suratTugas: $suratTugas
      }
    ''';
  }
}

class Token {
  final String token;
  final String refreshToken;

  Token({required this.token, required this.refreshToken});

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(token: json['access_token'], refreshToken: json['refresh_token']);
  }

  @override
  String toString() {
    return '''
      Token {
        token: $token,
        refreshToken: $refreshToken,
      }
    ''';
  }
}
