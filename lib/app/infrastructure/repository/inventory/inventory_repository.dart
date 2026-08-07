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
  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewTransferSp(
    int transferId,
  );
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukTransfer(
    KelengkapanProdukTransferDto dto,
  );
  Future<Either<BaseResponseFailure, Meta>> inputSnTransferSP(SubmitTransferSpModel data);
  Future<Either<BaseResponseFailure, Meta>> batalSnTransferSp(BatalSnTransferIdDto dto);
  Future<Either<BaseResponseFailure, Meta>> editQtyTransferSp(EditQtyTransferSpDto dto);
  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnPenerimaan(
    int transferId,
  );
  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewPenerimaan(
    int transferId,
  );
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukPenerimaan(
    KelengkapanProdukTransferDto dto,
  );
  Future<Either<BaseResponseFailure, Meta>> inputSnPenerimaan(SubmitTransferSpModel data);
  Future<Either<BaseResponseFailure, Meta>> batalSnPenerimaan(BatalSnTransferIdDto dto);
  Future<Either<BaseResponseFailure, Meta>> editQtyTerima(EditQtyTransferSpDto dto);
  Future<Either<BaseResponseFailure, BarangKeluarModelWithMeta>> barangKeluar(
    Meta metaSo,
    String? search,
  );
  Future<Either<BaseResponseFailure, DetailBarangKeluarModel>> detailBarangKeluar(
    int barangKeluarId,
  );
  Future<Either<BaseResponseFailure, SubmitBarangKeluarModel>> submitBarangKeluarInitial(
    DetailBarangKeluarModel detailBarangKeluarModel,
  );
  Future<Either<BaseResponseFailure, LoadViewSnBarangKeluarModelWithMeta>> loadViewSnBarangKeluar(
    int barangKeluarId,
  );
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukBarangKeluar(
    KelengkapanProdukBarangKeluarDto dto,
  );
  Future<Either<BaseResponseFailure, Meta>> inputSnBarangKeluar(SubmitBarangKeluarModel data);
  Future<Either<BaseResponseFailure, Meta>> batalSnBarangKeluar(BatalSnBarangKeluarDto dto);
  Future<Either<BaseResponseFailure, LoadViewBarangKeluarModelWithMeta>> loadViewBarangKeluar(
    int barangKeluarId,
  );
  Future<Either<BaseResponseFailure, Meta>> editQtyBarangKeluar(EditQtyBarangKeluarDto dto);
}
