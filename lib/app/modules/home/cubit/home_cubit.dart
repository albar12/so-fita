import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/path.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;
  var data = const HomeStateData();

  HomeCubit(this.repository) : super(const HomeInitial());

  Future<void> getDashboard() async {
    // emit(HomeLoading(data));
    var result = await repository.getDashboard();
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(HomeFailure(data));
        }
      },
      (r) {
        data = data.copyWith(getDashboardSuccess: true, homeModel: r);
        if (!isClosed) {
          emit(HomeLoaded(data));
        }
      },
    );
  }

  Future<void> getAuthModel() async {
    // emit(HomeLoading(data));
    var result = await repository.getAuthModel();
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(HomeFailure(data));
        }
      },
      (r) {
        data = data.copyWith(getDashboardSuccess: false, authModel: r);
        if (!isClosed) {
          emit(HomeLoaded(data));
        }
      },
    );
  }

  Future<void> logout(bool? fromExpired) async {
    emit(HomeLogoutProcess(data));
    var result = await repository.logout(false, fromExpired);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(HomeFailure(data));
        }
      },
      (r) {
        data = data.copyWith(isLogout: r);
        if (!isClosed) {
          emit(HomeLoaded(data));
        }
      },
    );
  }
}
