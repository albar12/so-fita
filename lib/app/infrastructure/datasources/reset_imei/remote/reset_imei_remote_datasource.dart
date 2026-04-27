import 'package:dartz/dartz.dart';

import '/path.dart';

class ResetImeiRemoteDatasource extends BaseDioService {
  Future<Either<BaseResponseFailure, Meta>> resetImei(String email) async {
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
      responseMethod: dio.post(EndpointApi.resetImei, data: data),
      uri: EndpointApi.resetImei,
    );
  }
}
