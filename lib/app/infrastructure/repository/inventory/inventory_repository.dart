import 'package:dartz/dartz.dart';

import '/path.dart';

abstract class InventoryRepository {
  Future<Either<BaseResponseFailure, BatchModelWithMeta>> batchsSO(Meta metaSo, String? search);
  Future<Either<BaseResponseFailure, BatchUserModel>> detailBatchSO(int batchId);
  Future<Either<BaseResponseFailure, StokOpnameModel>> stokOpnameInitial(
    BatchUserModel batchUserModel,
  );
  Future<Either<BaseResponseFailure, Meta>> submitSo(StokOpnameModel request);
}
