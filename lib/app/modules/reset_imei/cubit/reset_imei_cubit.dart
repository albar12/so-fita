import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/path.dart';

part 'reset_imei_state.dart';

class ResetImeiCubit extends Cubit<ResetImeiState> {
  final ResetImeiRepository repository;
  var data = const ResetImeiStateData();

  ResetImeiCubit(this.repository) : super(const ResetImeiInitial());

  Future<void> resetImei(String email) async {
    emit(ResetImeiLoading(data));
    var result = await repository.resetImei(email);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(ResetImeiFailure(data));
        }
      },
      (r) {
        data = data.copyWith(meta: r, resetSuccess: true);
        if (!isClosed) {
          emit(ResetImeiLoaded(data));
        }
      },
    );
  }
}
