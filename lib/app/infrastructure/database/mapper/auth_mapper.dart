import '/path.dart';

extension AuthModelExtension on AuthModel {
  AuthRealm toRealm() {
    return AuthRealm(
      id,
      nama,
      email,
      jabatan,
      nik: nik,
      profilePicture: profilePicture,
      suratTugas: suratTugas,
      signature: signature,
      validImage: validImage,
      spId: spId,
      vendorId: vendorId,
      isLogin: isLogin,
      token: token.toRealm(),
    );
  }
}

extension AuthRealmExtension on AuthRealm {
  AuthModel toModel() {
    return AuthModel(
      id: id,
      nama: nama,
      email: email,
      jabatan: jabatan,
      nik: nik,
      profilePicture: profilePicture,
      suratTugas: suratTugas,
      signature: signature,
      validImage: validImage,
      spId: spId,
      vendorId: vendorId,
      isLogin: isLogin,
      token: token!.toModel(),
    );
  }
}
