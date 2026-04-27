import 'package:dartz/dartz.dart';

import '/path.dart';

abstract class ResetImeiRepository {
  Future<Either<BaseResponseFailure, Meta>> resetImei(String email);
}
