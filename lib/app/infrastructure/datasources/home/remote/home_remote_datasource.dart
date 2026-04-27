import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '/path.dart';

class HomeRemoteDatasource extends BaseDioService {
  Future<Either<BaseResponseFailure, HomeModel>> getDashboard(String token) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, HomeModel>(
      fromJson: (data) {
        return HomeModel.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['data'],
      responseMethod: dio.get(EndpointApi.dashboard, options: Options(headers: headers)),
      uri: EndpointApi.dashboard,
    );
  }

  Future<Either<BaseResponseFailure, Meta>> logout(String token) async {
    var headers = {"Authorization": "Bearer $token"};
    return await baseFunction<BaseResponseFailure, Meta>(
      fromJson: (data) {
        return Meta.fromJson(data);
      },
      fromJsonError: (data) {
        return BaseResponseFailure.fromJson(data);
      },
      withMetaList: false,
      keyData: ['meta'],
      responseMethod: dio.post(EndpointApi.logout, options: Options(headers: headers)),
      uri: EndpointApi.logout,
    );
  }
}
