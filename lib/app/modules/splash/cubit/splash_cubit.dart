import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '/path.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final AuthRepository repository;
  var data = const SplashStateData();
  SplashCubit(this.repository) : super(const SplashInitial());

  Future<void> init() async {
    emit(SplashLoading(data));
    var response = await repository.checkIsLogin();
    response.fold(
      (l) {
        data = data.copyWith(error: some(l), loadingFinish: true);
        if (!isClosed) {
          emit(SplashFailure(data));
        }
      },
      (r) {
        data = data.copyWith(isLogin: r, loadingFinish: true);
        if (!isClosed) {
          emit(SplashLoaded(data));
        }
      },
    );
  }
}
