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

  @override
  Future<Either<BaseResponseFailure, BarangMasukModelWithMeta>> barangMasuk(
    Meta metaSo,
    String? search,
  ) async {
    return await executeWithTokenRetry<BarangMasukModelWithMeta>((token) async {
      try {
        var result = await remote.barangMasuk(token, metaSo, search);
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
  Future<Either<BaseResponseFailure, DetailBarangMasukModel>> detailBarangMasuk(
    int barangMasukId,
  ) async {
    return await executeWithTokenRetry<DetailBarangMasukModel>((token) async {
      try {
        var result = await remote.detailBarangMasuk(token, barangMasukId);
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
  Future<Either<BaseResponseFailure, SubmitBarangMasukModel>> submitBarangMasukInitial(
    DetailBarangMasukModel detailBarangMasukModel,
  ) async {
    try {
      SubmitBarangMasukModel submitBarangMasukModel = SubmitBarangMasukModel(
        barangMasukId: detailBarangMasukModel.barangMasukDetailModel.barangMasukId,
        noDokument: detailBarangMasukModel.barangMasukDetailModel.noDokument,
        spId: detailBarangMasukModel.barangMasukDetailModel.spId,
        bankId: detailBarangMasukModel.barangMasukDetailModel.bankId,
        detailBarangMasukId: null,
        produk: null,
        serialNumber: null,
        kelengkapan: null,
        qty: null,
      );
      return Right(submitBarangMasukModel);
    } catch (e) {
      return Left(
        BaseResponseFailure(
          meta: Meta(status: 500, message: "Terjadi kesalahan. Silahkan Periksa kembali."),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProduk(
    KelengkapanProdukDto dto,
  ) async {
    return await executeWithTokenRetry<KelengkapanProdukModelWithMeta>((token) async {
      try {
        var result = await remote.kelengkapanProduk(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> inputSnBarangmasuk(SubmitBarangMasukModel data) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.inputSnBarangmasuk(token, data);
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
  Future<Either<BaseResponseFailure, LoadViewSnBarangMasukModelWithMeta>> loadViewSnBarangMasuk(
    int barangMasukId,
  ) async {
    return await executeWithTokenRetry<LoadViewSnBarangMasukModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewSnBarangMasuk(token, barangMasukId);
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
  Future<Either<BaseResponseFailure, LoadViewBarangMasukModelWithMeta>> loadViewBarangMasuk(
    int barangMasukId,
  ) async {
    return await executeWithTokenRetry<LoadViewBarangMasukModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewBarangMasuk(token, barangMasukId);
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
  Future<Either<BaseResponseFailure, Meta>> batalSnBarangMasuk(BatalSnBarangMasukDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.batalSnBarangMasuk(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> editQtyBarangMasuk(EditQtyBarangMasukDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.editQtyBarangMasuk(token, dto);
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
  Future<Either<BaseResponseFailure, TransferSpModelWithMeta>> transferSp(
    Meta metaSo,
    String? search,
  ) async {
    return await executeWithTokenRetry<TransferSpModelWithMeta>((token) async {
      try {
        var result = await remote.transferSp(token, metaSo, search);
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
  Future<Either<BaseResponseFailure, DetailTransferSpModel>> detailTransferSp(
    int transferId,
  ) async {
    return await executeWithTokenRetry<DetailTransferSpModel>((token) async {
      try {
        var result = await remote.detailTransferSp(token, transferId);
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
  Future<Either<BaseResponseFailure, SubmitTransferSpModel>> submitTransferSpInitial(
    DetailTransferSpModel detailTransferSpModel,
  ) async {
    try {
      SubmitTransferSpModel submitTransferSpModel = SubmitTransferSpModel(
        transferId: detailTransferSpModel.transferSpDetailModel.transferId,
        noDokument: detailTransferSpModel.transferSpDetailModel.noDokument,
        spId: detailTransferSpModel.transferSpDetailModel.spId,
        bankId: detailTransferSpModel.transferSpDetailModel.bankId,
        detailTransferId: null,
        produk: null,
        serialNumber: null,
        kelengkapan: null,
        qty: null,
        status: detailTransferSpModel.transferSpDetailModel.status,
      );
      return Right(submitTransferSpModel);
    } catch (e) {
      return Left(
        BaseResponseFailure(
          meta: Meta(status: 500, message: "Terjadi kesalahan. Silahkan Periksa kembali."),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnTransferSp(
    int transferId,
  ) async {
    return await executeWithTokenRetry<LoadViewSnTransferSpModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewSnTransferSp(token, transferId);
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
  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewTransferSp(
    int transferId,
  ) async {
    return await executeWithTokenRetry<LoadViewTransferSpModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewTransferSp(token, transferId);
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
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukTransfer(
    KelengkapanProdukTransferDto dto,
  ) async {
    return await executeWithTokenRetry<KelengkapanProdukModelWithMeta>((token) async {
      try {
        var result = await remote.kelengkapanProdukTransfer(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> inputSnTransferSP(SubmitTransferSpModel data) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.inputSnTransferSP(token, data);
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
  Future<Either<BaseResponseFailure, Meta>> batalSnTransferSp(BatalSnTransferIdDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.batalSnTransferSp(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> editQtyTransferSp(EditQtyTransferSpDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.editQtyTransferSp(token, dto);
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
  Future<Either<BaseResponseFailure, LoadViewSnTransferSpModelWithMeta>> loadViewSnPenerimaan(
    int transferId,
  ) async {
    return await executeWithTokenRetry<LoadViewSnTransferSpModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewSnPenerimaan(token, transferId);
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
  Future<Either<BaseResponseFailure, LoadViewTransferSpModelWithMeta>> loadViewPenerimaan(
    int transferId,
  ) async {
    return await executeWithTokenRetry<LoadViewTransferSpModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewPenerimaan(token, transferId);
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
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukPenerimaan(
    KelengkapanProdukTransferDto dto,
  ) async {
    return await executeWithTokenRetry<KelengkapanProdukModelWithMeta>((token) async {
      try {
        var result = await remote.kelengkapanProdukPenerimaan(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> inputSnPenerimaan(SubmitTransferSpModel data) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.inputSnPenerimaan(token, data);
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
  Future<Either<BaseResponseFailure, Meta>> batalSnPenerimaan(BatalSnTransferIdDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.batalSnPenerimaan(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> editQtyTerima(EditQtyTransferSpDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.editQtyTerima(token, dto);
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
  Future<Either<BaseResponseFailure, BarangKeluarModelWithMeta>> barangKeluar(
    Meta metaSo,
    String? search,
  ) async {
    return await executeWithTokenRetry<BarangKeluarModelWithMeta>((token) async {
      try {
        var result = await remote.barangKeluar(token, metaSo, search);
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
  Future<Either<BaseResponseFailure, DetailBarangKeluarModel>> detailBarangKeluar(
    int barangKeluarId,
  ) async {
    return await executeWithTokenRetry<DetailBarangKeluarModel>((token) async {
      try {
        var result = await remote.detailBarangKeluar(token, barangKeluarId);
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
  Future<Either<BaseResponseFailure, SubmitBarangKeluarModel>> submitBarangKeluarInitial(
    DetailBarangKeluarModel detailBarangKeluarModel,
  ) async {
    try {
      SubmitBarangKeluarModel submitBarangKeluarModel = SubmitBarangKeluarModel(
        barangKeluarId: detailBarangKeluarModel.barangKeluarDetailModel.barangKeluarId,
        noDokument: detailBarangKeluarModel.barangKeluarDetailModel.noDokument,
        spId: detailBarangKeluarModel.barangKeluarDetailModel.spId,
        bankId: detailBarangKeluarModel.barangKeluarDetailModel.bankId,
        detailBarangKeluarId: null,
        produk: null,
        serialNumber: null,
        kelengkapan: null,
        qty: null,
        teknisiId: null,
      );
      return Right(submitBarangKeluarModel);
    } catch (e) {
      return Left(
        BaseResponseFailure(
          meta: Meta(status: 500, message: "Terjadi kesalahan. Silahkan Periksa kembali."),
        ),
      );
    }
  }

  @override
  Future<Either<BaseResponseFailure, LoadViewSnBarangKeluarModelWithMeta>> loadViewSnBarangKeluar(
    int barangKeluarId,
  ) async {
    return await executeWithTokenRetry<LoadViewSnBarangKeluarModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewSnBarangKeluar(token, barangKeluarId);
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
  Future<Either<BaseResponseFailure, KelengkapanProdukModelWithMeta>> kelengkapanProdukBarangKeluar(
    KelengkapanProdukBarangKeluarDto dto,
  ) async {
    return await executeWithTokenRetry<KelengkapanProdukModelWithMeta>((token) async {
      try {
        var result = await remote.kelengkapanProdukBarangKeluar(token, dto);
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
  Future<Either<BaseResponseFailure, Meta>> inputSnBarangKeluar(
    SubmitBarangKeluarModel data,
  ) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.inputSnBarangKeluar(token, data);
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
  Future<Either<BaseResponseFailure, Meta>> batalSnBarangKeluar(BatalSnBarangKeluarDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.batalSnBarangKeluar(token, dto);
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
  Future<Either<BaseResponseFailure, LoadViewBarangKeluarModelWithMeta>> loadViewBarangKeluar(
    int barangKeluarId,
  ) async {
    return await executeWithTokenRetry<LoadViewBarangKeluarModelWithMeta>((token) async {
      try {
        var result = await remote.loadViewBarangKeluar(token, barangKeluarId);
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
  Future<Either<BaseResponseFailure, Meta>> editQtyBarangKeluar(EditQtyBarangKeluarDto dto) async {
    return await executeWithTokenRetry<Meta>((token) async {
      try {
        var result = await remote.editQtyBarangKeluar(token, dto);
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
}
