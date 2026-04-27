import 'package:dartz/dartz.dart';

import '/path.dart';

class ResetImeiRepositoryImpl implements ResetImeiRepository {
  final ResetImeiRemoteDatasource remote;
  final AppDatabase database;
  ResetImeiRepositoryImpl({required this.remote, required this.database});

  @override
  Future<Either<BaseResponseFailure, Meta>> resetImei(String email) async {
    try {
      var result = await remote.resetImei(email);
      if (result.isRight()) {}

      if (result.isLeft()) {
        result.fold((l) async {}, (r) {});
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
