import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

import '/path.dart';

class AuthRemoteDatasource extends BaseDioService {
  Future<Either<BaseResponseFailure, AuthModel>> login(LoginRequestDto request) async {
    return await baseFunction<BaseResponseFailure, AuthModel>(
      fromJson: (data) {
        return AuthModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      customLog: "login request : $request",
      withMetaList: false,
      keyData: ['data'],
      responseMethod: dio.post(EndpointApi.login, data: request.toJson()),
      uri: EndpointApi.login,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> forgotPassword(String email) async {
    var data = {"email": email};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['meta'],
      responseMethod: dio.post(EndpointApi.forgotPassword, data: data),
      uri: EndpointApi.forgotPassword,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> requestOTP(String email) async {
    var data = {"email": email};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['meta'],
      responseMethod: dio.post(EndpointApi.requestOtp, data: data),
      uri: EndpointApi.requestOtp,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> verifyOtp(String email, String kode) async {
    var data = {"email": email, "otp_code": kode};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['meta'],
      responseMethod: dio.post(EndpointApi.verifyOtp, data: data),
      uri: EndpointApi.verifyOtp,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> updatePassword(UpdatePasswordRequestDto request) async {
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['meta'],
      responseMethod: dio.put(EndpointApi.updatePassword, data: request.toJson()),
      uri: EndpointApi.updatePassword,
    );
  }

  Future<Either<BaseResponseFailure, Token>> refreshToken(String refreshToken) async {
    var data = {"refresh_token": refreshToken};
    return await baseFunction<BaseResponseFailure, Token>(
      fromJson: (data) {
        return Token.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['data'],
      responseMethod: dio.post(EndpointApi.refreshToken, data: data),
      uri: EndpointApi.refreshToken,
    );
  }

  Future<String> downloadSignature(String urlSignature) async {
    try {
      Dio dio = Dio();
      Directory? docDir = await getExternalStorageDirectory();
      String filePath = '${docDir!.path}/signature_teknisi.png';
      var checkFile = await File(filePath).exists();
      if (checkFile) {
        await File(filePath).delete();
      }

      await dio.download(urlSignature, filePath);

      return filePath;
    } catch (e) {
      customErrorLog(e.toString());
      return "";
    }
  }
}
