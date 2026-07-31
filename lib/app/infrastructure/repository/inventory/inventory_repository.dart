import 'package:dartz/dartz.dart';

import '/path.dart';

abstract class InventoryRepository {
  Future<Either<BaseResponseFailure, BatchModelWithMeta>> batchsSO(Meta metaSo, String? search);
  Future<Either<BaseResponseFailure, BatchUserModel>> detailBatchSO(int batchId);
  Future<Either<BaseResponseFailure, StokOpnameModel>> stokOpnameInitial(
    BatchUserModel batchUserModel,
  );
  Future<Either<BaseResponseFailure, Meta>> submitSo(StokOpnameModel request);
  Future<Either<BaseResponseFailure, BarangMasukModelWithMeta>> barangMasuk(
    Meta metaSo,
    String? search,
  );
  Future<Either<BaseResponseFailure, DetailBarangMasukModel>> detailBarangMasuk(int barangMasukId);
  Future<Either<BaseResponseFailure, SubmitBarangMasukModel>> submitBarangMasukInitial(
    DetailBarangMasukModel detailBarangMasukModel,
  );
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProduk(
    KelengkapanProdukDto dto,
  );
  Future<Either<BaseResponseFailure, Meta>> inputSnBarangmasuk(SubmitBarangMasukModel data);
  Future<Either<BaseResponseFailure, LoadViewSnBarangMasukModelWithMeta>> loadViewSnBarangMasuk(
    int barangMasukId,
  );
  Future<Either<BaseResponseFailure, LoadViewBarangMasukModelWithMeta>> loadViewBarangMasuk(
    int barangMasukId,
  );
  Future<Either<BaseResponseFailure, Meta>> batalSnBarangMasuk(BatalSnBarangMasukDto dto);
  Future<Either<BaseResponseFailure, Meta>> editQtyBarangMasuk(EditQtyBarangMasukDto dto);
  Future<Either<BaseResponseFailure, TransferSpModelWithMeta>> transferSp(
    Meta metaSo,
    String? search,
  );
  Future<Either<BaseResponseFailure, DetailTransferSpModel>> detailTransferSp(int transferId);
  Future<Either<BaseResponseFailure, SubmitTransferSpModel>> submitTransferSpInitial(
    DetailTransferSpModel detailTransferSpModel,
  );
  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnTransferSp(
    int transferId,
  );
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukTransfer(
    KelengkapanProdukTransferDto dto,
  );
  Future<Either<BaseResponseFailure, Meta>> inputSnTransferSP(SubmitTransferSpModel data);
  Future<Either<BaseResponseFailure, Meta>> batalSnTransferSp(BatalSnTransferIdDto dto);
}
