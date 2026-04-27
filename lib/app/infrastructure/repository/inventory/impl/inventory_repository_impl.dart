import 'package:dartz/dartz.dart';

import '/path.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final InventoryRemoteDatasource remote;
  final AppDatabase database;
  InventoryRepositoryImpl({required this.remote, required this.database});

  @override
  Future<Either<BaseResponseFailure, BatchModelWithMeta>> batchsSO(
    Meta metaSo,
    String? search,
  ) async {
    return await executeWithTokenRetry<BatchModelWithMeta>((token) async {
      try {
        var result = await remote.batchsSO(token, metaSo, search);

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
  Future<Either<BaseResponseFailure, BatchUserModel>> detailBatchSO(int batchId) async {
    return await executeWithTokenRetry<BatchUserModel>((token) async {
      try {
        var result = await remote.detailBatchSO(token, batchId);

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
  Future<Either<BaseResponseFailure, StokOpnameModel>> stokOpnameInitial(
    BatchUserModel batchUserModel,
  ) async {
    try {
      StokOpnameModel stokOpnameModel = StokOpnameModel(
        idBatch: batchUserModel.id,
        product: null,
        serialNumber: null,
        qty: null,
        imagePath: [],
      );
      return Right(stokOpnameModel);
    } catch (e) {
      return Left(
        BaseResponseFailure(
          meta: Meta(status: 500, message: "Terjadi kesalahan. Silahkan Periksa kembali."),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, Meta>> submitSo(StokOpnameModel request) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var response = await remote.submitSO(request, token);

        return response;
      } catch (e) {
        customErrorLog(e.toString());
        return Left(BaseResponseFailure(meta: Meta(message: e.toString())));
      }
    });
  }
}
