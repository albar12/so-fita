import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:realm/realm.dart';
import '/path.dart';

Future<Either<BaseResponseFailure, T>> executeWithTokenRetry<T>(
  Future<Either<BaseResponseFailure, T>> Function(String token) requestFn,
) async {
  Realm? realm;
  // final storage = di.get<BaseStorage>();
  final storage = BaseStorage(storage: const FlutterSecureStorage());
  // final token = await storage.getString("token");

  final remote = AuthRemoteDatasource();
  final config = AppRealmConfig.make();

  realm = Realm(config);
  final appDatabase = AppDatabase(realm);
  final token = appDatabase.authDao.getAll().first.token?.token;

  final local = AuthLocalDatasource(storage: storage);
  final authRepository = AuthRepositoryImpl(remote: remote, database: appDatabase);

  var result = await requestFn(token ?? '');

  final failure = result.fold((l) => l, (r) => null);

  if (failure != null &&
      (failure.meta.message == "Token telah kadaluwarsa" ||
          failure.meta.message == "Token sudah kadaluwarsa")) {
    // final refreshToken = await storage.getString("refreshToken");
    final refreshToken = appDatabase.authDao.getAll().first.token?.refreshToken;

    final refreshResult = await authRepository.refreshToken(refreshToken ?? '');

    if (refreshResult.isRight()) {
      final newToken = await storage.getString("token");
      return await requestFn(newToken ?? '');
    } else {
      return Left(BaseResponseFailure(meta: Meta(message: "Gagal refresh token")));
    }
  }

  return result;
}
