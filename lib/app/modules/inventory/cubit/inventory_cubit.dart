import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';
import 'package:bloc/bloc.dart';
import '/path.dart';

part 'inventory_state.dart';

class InventoryCubit extends Cubit<InventoryState> {
  final InventoryRepository repository;
  final HomeRepository homeRepository;

  var data = const InventoryStateData();
  InventoryCubit(this.repository, this.homeRepository) : super(const InventoryInitial());

  Future<void> batchsSO(Meta metaSo, {String? search}) async {
    emit(InventoryLoading(data));
    var result = await repository.batchsSO(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          batchs: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadBatchSo(Meta metaSo) async {
    emit(InventoryLoadBatch(data));
    var result = await repository.batchsSO(metaSo, null);
    result.fold(
      (l) {
        data = data.copyWith(failure: some(l));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) async {
        var resultBatch = r.data;
        final previousBatch = data.batchs ?? [];
        final newBatch = [...previousBatch, ...resultBatch];
        data = data.copyWith(
          batchs: newBatch,
          enablePullUp: r.meta.page! < r.meta.lastPage! ? true : false,
          metaSo: r.meta,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> searchBatchsSO(Meta metaSo, {String? search}) async {
    var result = await repository.batchsSO(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          batchs: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> detailBatchSO(int batchId) async {
    emit(InventoryBatchProcess(data));
    var result = await repository.detailBatchSO(batchId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(batchUserModel: r, successGetDetailBatch: true);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> stokOpnameInitial(BatchUserModel batchUserModel) async {
    emit(InventoryLoading(data));
    var result = await repository.stokOpnameInitial(batchUserModel);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(stokOpnameModel: r);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> stokOpnameUpdate(StokOpnameModel stokOpnameModel) async {
    emit(InventorySoUpdate(data));
    data = data.copyWith(stokOpnameModel: stokOpnameModel);
    if (!isClosed) {
      emit(InventoryLoaded(data));
    }
  }

  Future<void> submitSo(StokOpnameModel request) async {
    emit(InventoryProcessing(data));
    var result = await repository.submitSo(request);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(successSubmitSo: true);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> logout(bool? fromExpired) async {
    var result = await homeRepository.logout(false, fromExpired);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(isLogout: r);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> barangMasuk(Meta metaSo, {String? search}) async {
    emit(InventoryLoading(data));
    var result = await repository.barangMasuk(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          barangMasuks: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadBarangMasuk(Meta metaSo) async {
    emit(InventoryLoadBatch(data));
    var result = await repository.barangMasuk(metaSo, null);
    result.fold(
      (l) {
        data = data.copyWith(failure: some(l));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) async {
        var resultBarangMasuks = r.data;
        final previousBarangMasuks = data.barangMasuks ?? [];
        final newBarangMasuks = [...previousBarangMasuks, ...resultBarangMasuks];
        data = data.copyWith(
          barangMasuks: newBarangMasuks,
          enablePullUp: r.meta.page! < r.meta.lastPage! ? true : false,
          metaSo: r.meta,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> searchBarangMasuk(Meta metaSo, {String? search}) async {
    var result = await repository.barangMasuk(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          barangMasuks: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> detailBarangMasuk(int barangMasukId) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.detailBarangMasuk(barangMasukId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          detailBarangMasukModel: r,
          successDetailBarangMasuk: true,
          viewSnShow: false,
          viewShow: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> submitBarangMasukUpdate(SubmitBarangMasukModel submitBarangMasukModel) async {
    emit(InventorySoUpdate(data));
    data = data.copyWith(
      submitBarangMasukModel: submitBarangMasukModel,
      kelengkapanShow: false,
      viewSnShow: false,
      viewShow: false,
      inputSnSuccess: false,
      batalSnSuccess: false,
      editQtySuccess: false,
    );
    if (!isClosed) {
      emit(InventoryLoaded(data));
    }
  }

  Future<void> submitBarangMasukInitial(DetailBarangMasukModel detailBarangMasukModel) async {
    emit(InventoryLoading(data));
    var result = await repository.submitBarangMasukInitial(detailBarangMasukModel);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(submitBarangMasukModel: r);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> kelengkapanBarangMasukDialog(KelengkapanProdukDto dto) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.kelengkapanProduk(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          kelengkapanProduk: r.data,
          kelengkapanShow: true,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewSnBarangMasuk(int barangMasukId) async {
    data = data.copyWith(viewSnShow: true, successDetailBarangMasuk: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewSnBarangMasuk(barangMasukId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewSnBarangMasuk: r.data,
          viewSnShow: true,
          viewShow: false,
          successDetailBarangMasuk: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewBarangMasuk(int barangMasukId) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewBarangMasuk(barangMasukId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewBarangMasuk: r.data,
          viewShow: true,
          viewSnShow: false,
          successDetailBarangMasuk: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> inputSnBarangmasuk(SubmitBarangMasukModel dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.inputSnBarangmasuk(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          inputSnSuccess: true,
          batalSnSuccess: false,
          editQtySuccess: false,
          kelengkapanShow: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> batalSnBarangMasuk(BatalSnBarangMasukDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.batalSnBarangMasuk(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(batalSnSuccess: true, editQtySuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> editQtyBarangMasuk(EditQtyBarangMasukDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.editQtyBarangMasuk(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(editQtySuccess: true, batalSnSuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> transferSp(Meta metaSo, {String? search}) async {
    emit(InventoryLoading(data));
    var result = await repository.transferSp(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          transferSp: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadTransferSp(Meta metaSo) async {
    emit(InventoryLoadBatch(data));
    var result = await repository.transferSp(metaSo, null);
    result.fold(
      (l) {
        data = data.copyWith(failure: some(l));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) async {
        var resultTransferSP = r.data;
        final previousTransferSP = data.transferSp ?? [];
        final newTransferSP = [...previousTransferSP, ...resultTransferSP];
        data = data.copyWith(
          transferSp: newTransferSP,
          enablePullUp: r.meta.page! < r.meta.lastPage! ? true : false,
          metaSo: r.meta,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> searchTransferSp(Meta metaSo, {String? search}) async {
    var result = await repository.transferSp(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          transferSp: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> detailTransferSp(int transferId) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.detailTransferSp(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          detailTransferSpModel: r,
          successDetailtransferSp: true,
          viewSnShow: false,
          viewShow: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> submitTransferSPInitial(DetailTransferSpModel detailTransferSpModel) async {
    emit(InventoryLoading(data));
    var result = await repository.submitTransferSpInitial(detailTransferSpModel);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(submitTransferSpModel: r);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> submitTransferSpUpdate(SubmitTransferSpModel submitTransferSpModel) async {
    emit(InventorySoUpdate(data));
    data = data.copyWith(
      submitTransferSpModel: submitTransferSpModel,
      kelengkapanShow: false,
      viewSnShow: false,
      viewShow: false,
      inputSnSuccess: false,
      batalSnSuccess: false,
      editQtySuccess: false,
    );
    if (!isClosed) {
      emit(InventoryLoaded(data));
    }
  }

  Future<void> loadViewSnTransferSp(int transferId) async {
    data = data.copyWith(viewSnShow: true, successDetailtransferSp: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewSnTransferSp(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewSnTransferSp: r.data,
          viewSnShow: true,
          viewShow: false,
          successDetailtransferSp: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewTransferSp(int transferId) async {
    data = data.copyWith(viewSnShow: false, successDetailtransferSp: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewTransferSp(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewTransferSp: r.data,
          viewSnShow: false,
          viewShow: true,
          successDetailtransferSp: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> kelengkapanTransferSpDialog(KelengkapanProdukTransferDto dto) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.kelengkapanProdukTransfer(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          kelengkapanProduk: r.data,
          kelengkapanShow: true,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> inputSnTransferSP(SubmitTransferSpModel dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.inputSnTransferSP(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          inputSnSuccess: true,
          batalSnSuccess: false,
          editQtySuccess: false,
          kelengkapanShow: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> batalSnTransferSp(BatalSnTransferIdDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.batalSnTransferSp(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(batalSnSuccess: true, editQtySuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> editQtyTransferSp(EditQtyTransferSpDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.editQtyTransferSp(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(editQtySuccess: true, batalSnSuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewSnPenerimaan(int transferId) async {
    data = data.copyWith(viewSnShow: true, successDetailtransferSp: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewSnPenerimaan(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewSnTransferSp: r.data,
          viewSnShow: true,
          viewShow: false,
          successDetailtransferSp: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewPenerimaan(int transferId) async {
    data = data.copyWith(viewSnShow: false, successDetailtransferSp: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewPenerimaan(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewTransferSp: r.data,
          viewSnShow: false,
          viewShow: true,
          successDetailtransferSp: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> kelengkapanProdukPenerimaan(KelengkapanProdukTransferDto dto) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.kelengkapanProdukPenerimaan(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          kelengkapanProduk: r.data,
          kelengkapanShow: true,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> inputSnPenerimaan(SubmitTransferSpModel dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.inputSnPenerimaan(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          inputSnSuccess: true,
          batalSnSuccess: false,
          editQtySuccess: false,
          kelengkapanShow: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> batalSnPenerimaan(BatalSnTransferIdDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.batalSnPenerimaan(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(batalSnSuccess: true, editQtySuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> editQtyTerima(EditQtyTransferSpDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.editQtyTerima(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(editQtySuccess: true, batalSnSuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> barangKeluar(Meta metaSo, {String? search}) async {
    emit(InventoryLoading(data));
    var result = await repository.barangKeluar(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          barangKeluars: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadBarangKeluar(Meta metaSo) async {
    emit(InventoryLoadBatch(data));
    var result = await repository.barangKeluar(metaSo, null);
    result.fold(
      (l) {
        data = data.copyWith(failure: some(l));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) async {
        var resultBarangKeluars = r.data;
        final previousBarangKeluars = data.barangKeluars ?? [];
        final newBarangKeluars = [...previousBarangKeluars, ...resultBarangKeluars];
        data = data.copyWith(
          barangKeluars: newBarangKeluars,
          enablePullUp: r.meta.page! < r.meta.lastPage! ? true : false,
          metaSo: r.meta,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> searchBarangKeluar(Meta metaSo, {String? search}) async {
    var result = await repository.barangKeluar(metaSo, search);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          barangKeluars: r.data,
          metaSo: r.meta,
          enablePullUp: true,
          successGetBatchs: true,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> detailBarangKeluar(int transferId) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.detailBarangKeluar(transferId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          detailBarangKeluarModel: r,
          successDetailBarangKeluar: true,
          viewSnShow: false,
          viewShow: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> submitBarangKeluarInitial(DetailBarangKeluarModel detailBarangKeluarModel) async {
    emit(InventoryLoading(data));
    var result = await repository.submitBarangKeluarInitial(detailBarangKeluarModel);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(submitBarangKeluarModel: r);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> submitBarangKeluarUpdate(SubmitBarangKeluarModel submitBarangKeluarModel) async {
    emit(InventorySoUpdate(data));
    data = data.copyWith(
      submitBarangKeluarModel: submitBarangKeluarModel,
      kelengkapanShow: false,
      viewSnShow: false,
      viewShow: false,
      inputSnSuccess: false,
      batalSnSuccess: false,
      editQtySuccess: false,
    );
    if (!isClosed) {
      emit(InventoryLoaded(data));
    }
  }

  Future<void> loadViewSnBarangKeluar(int barangKeluarId) async {
    data = data.copyWith(viewSnShow: true, successDetailBarangKeluar: false);
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewSnBarangKeluar(barangKeluarId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewSnBarangKeluar: r.data,
          viewSnShow: true,
          viewShow: false,
          successDetailBarangKeluar: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> kelengkapanBarangKeluarDialog(KelengkapanProdukBarangKeluarDto dto) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.kelengkapanProdukBarangKeluar(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          kelengkapanProduk: r.data,
          kelengkapanShow: true,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> inputSnBarangKeluar(SubmitBarangKeluarModel dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.inputSnBarangKeluar(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          inputSnSuccess: true,
          batalSnSuccess: false,
          editQtySuccess: false,
          kelengkapanShow: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> batalSnBarangKeluar(BatalSnBarangKeluarDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.batalSnBarangKeluar(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(batalSnSuccess: true, editQtySuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> loadViewBarangKeluar(int barangKeluarId) async {
    emit(InventoryDetailProcess(data));
    var result = await repository.loadViewBarangKeluar(barangKeluarId);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(
          loadViewBarangKeluar: r.data,
          viewShow: true,
          viewSnShow: false,
          successDetailBarangMasuk: false,
          inputSnSuccess: false,
          batalSnSuccess: false,
          editQtySuccess: false,
        );
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }

  Future<void> editQtyBarangKeluar(EditQtyBarangKeluarDto dto) async {
    emit(InventoryProcessing(data));
    var result = await repository.editQtyBarangKeluar(dto);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(InventoryFailure(data));
        }
      },
      (r) {
        data = data.copyWith(editQtySuccess: true, batalSnSuccess: false);
        if (!isClosed) {
          emit(InventoryLoaded(data));
        }
      },
    );
  }
}
