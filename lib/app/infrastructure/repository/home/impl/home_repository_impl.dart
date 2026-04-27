import 'package:dartz/dartz.dart';

import '/path.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource remote;
  final AppDatabase database;
  HomeRepositoryImpl({required this.remote, required this.database});

  @override
  Future<Either<BaseResponseFailure, HomeModel>> getDashboard() async {
    return await executeWithTokenRetry<HomeModel>((token) async {
      try {
        var result = await remote.getDashboard(token);

        return result;
      } catch (e) {
        customErrorLog(e.toString());
        return Left(
          BaseResponseFailure(
            meta: Meta(message: "Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS"),
          ),
        );
      }
    });
  }

  @override
  Future<Either<BaseResponseFailure, AuthModel>> getAuthModel() async {
    try {
      var auth = database.authDao.getAll().first;
      return Right(auth.toModel());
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
  Future<Either<BaseResponseFailure, bool>> logout(bool? fromAtuh, bool? fromExpired) async {
    try {
      database.authDao.clearAll();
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
}
