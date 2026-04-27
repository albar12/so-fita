import 'package:dartz/dartz.dart';

import '/path.dart';

abstract class HomeRepository {
  Future<Either<BaseResponseFailure, HomeModel>> getDashboard();
  Future<Either<BaseResponseFailure, AuthModel>> getAuthModel();
  Future<Either<BaseResponseFailure, bool>> logout(bool? fromAtuh, bool? fromExpired);
}
