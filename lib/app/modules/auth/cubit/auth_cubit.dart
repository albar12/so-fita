import 'package:equatable/equatable.dart';
import 'package:dartz/dartz.dart';
import 'package:bloc/bloc.dart';
import '/path.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  var data = const AuthStateData();
  AuthCubit(this.repository) : super(const AuthInitial());

  Future<void> login(LoginRequestDto request) async {
    emit(AuthLoading(data));
    var result = await repository.login(request);
    result.fold(
      (r) {
        data = data.copyWith(failure: some(r));
        if (!isClosed) {
          emit(AuthFailure(data));
        }
      },
      (r) {
        data = data.copyWith(loginSuccess: true);
        if (!isClosed) {
          emit(AuthLoaded(data));
        }
      },
    );
  }

  Future<void> showContent() async {
    data = data.copyWith(showContent: true);
    if (!isClosed) {
      emit(AuthLoaded(data));
    }
  }
}
