import 'package:dartz/dartz.dart';
import '/path.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remote;
  final AppDatabase database;
  AuthRepositoryImpl({required this.remote, required this.database});

  @override
  Future<Either<BaseResponseFailure, AuthModel>> login(LoginRequestDto request) async {
    try {
      var result = await remote.login(request);
      if (result.isRight()) {
        final r = result.getOrElse(() => throw Exception("Login gagal"));

        // tunggu proses async download selesai
        if (r.signature != null) {
          final signaturePath = await remote.downloadSignature(r.signature ?? '');
          // lalu jalankan insert synchronous
          final auth = AuthModel(
            id: r.id,
            nama: r.nama,
            email: r.email,
            jabatan: r.jabatan,
            nik: r.nik,
            profilePicture: r.profilePicture,
            suratTugas: r.suratTugas,
            signature: signaturePath,
            validImage: r.validImage,
            spId: r.spId,
            vendorId: r.vendorId,
            isLogin: true,
            token: Token(token: r.token.token, refreshToken: r.token.refreshToken),
          );

          database.authDao.insert(auth.toRealm());
        } else {
          final auth = AuthModel(
            id: r.id,
            nama: r.nama,
            email: r.email,
            jabatan: r.jabatan,
            nik: r.nik,
            profilePicture: r.profilePicture,
            suratTugas: r.suratTugas,
            validImage: r.validImage,
            spId: r.spId,
            vendorId: r.vendorId,
            isLogin: true,
            token: Token(token: r.token.token, refreshToken: r.token.refreshToken),
          );

          database.authDao.insert(auth.toRealm());
        }
      }

      return result;
    } catch (e) {
      return Left(
        BaseResponseFailure(
          meta: Meta(status: 500, message: "Terjadi kesalahan. Silahkan Periksa kembali."),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, bool>> checkIsLogin() async {
    try {
      // var storage = di.get<BaseStorage>();
      // var isLogin = await storage.getBool("isLogin");

      var auth = database.authDao.getAll().firstOrNull;

      var isLogin = auth?.isLogin;

      return Right(isLogin ?? false);
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, bool>> checkSyncron() async {
    try {
      var storage = di.get<BaseStorage>();
      var lastSync = await storage.getInt('lastSync');

      return Right(lastSync != null ? true : false);
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, bool>> resetSyncron() async {
    try {
      var storage = di.get<BaseStorage>();
      var lastSync = await storage.remove('lastSync');

      return Right(true);
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Meta>> forgotPassword(String email) async {
    try {
      var result = await remote.forgotPassword(email);

      return result;
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Meta>> requestOTP(String email) async {
    try {
      var result = await remote.requestOTP(email);

      return result;
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Meta>> verifyOtp(String email, String kode) async {
    try {
      var result = await remote.verifyOtp(email, kode);
      return result;
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Meta>> updatePassword(UpdatePasswordRequestDto request) async {
    try {
      var result = await remote.updatePassword(request);
      return result;
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Token>> refreshToken(String refreshToken) async {
    try {
      var result = await remote.refreshToken(refreshToken);
      if (result.isRight()) {
        final r = result.getOrElse(() => throw Exception("Terjadi Kesalahan"));
        var auth = database.authDao.getAll().first;

        var authModel = auth.toModel();

        authModel.token = Token(token: r.token, refreshToken: r.refreshToken);

        database.authDao.update(authModel.toRealm());
      }

      return result;
    } catch (e) {
      customErrorLog(e.toString());
      return Left(
        BaseResponseFailure(
          meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
        ),
      );
    }
  }
}
