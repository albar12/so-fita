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
}
