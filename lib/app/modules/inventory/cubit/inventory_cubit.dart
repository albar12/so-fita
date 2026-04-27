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
}
