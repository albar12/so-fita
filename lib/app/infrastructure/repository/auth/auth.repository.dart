import 'package:dartz/dartz.dart';
import '/path.dart';

abstract class AuthRepository {
  Future<Either<BaseResponseFailure, AuthModel>> login(LoginRequestDto request);
  Future<Either<BaseResponseFailure, bool>> checkIsLogin();
  Future<Either<BaseResponseFailure, bool>> checkSyncron();
  Future<Either<BaseResponseFailure, bool>> resetSyncron();
  Future<Either<BaseResponseFailure, Meta>> forgotPassword(String email);
  Future<Either<BaseResponseFailure, Meta>> requestOTP(String email);
  Future<Either<BaseResponseFailure, Meta>> verifyOtp(String email, String kode);
  Future<Either<BaseResponseFailure, Meta>> updatePassword(UpdatePasswordRequestDto request);
  Future<Either<BaseResponseFailure, Token>> refreshToken(String refreshToken);
}
