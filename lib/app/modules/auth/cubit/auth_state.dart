part of 'auth_cubit.dart';

class AuthStateData extends Equatable {
  final Option<BaseResponseFailure> failure;
  final bool loginSuccess;
  final bool showContent;

  const AuthStateData({
    this.failure = const None(),
    this.loginSuccess = false,
    this.showContent = false,
  });

  @override
  List<Object?> get props => [failure, loginSuccess, showContent];

  AuthStateData copyWith({
    Option<BaseResponseFailure>? failure,
    bool? loginSuccess,
    bool? showContent,
  }) {
    return AuthStateData(
      failure: failure ?? this.failure,
      loginSuccess: loginSuccess ?? this.loginSuccess,
      showContent: showContent ?? this.showContent,
    );
  }

  @override
  String toString() => 'AuthStateData(failure: $failure, loginSuccess: $loginSuccess)';
}

sealed class AuthState extends Equatable {
  final AuthStateData data;
  const AuthState(this.data);

  @override
  List<Object> get props => [data];
}

final class AuthInitial extends AuthState {
  const AuthInitial() : super(const AuthStateData());
}

final class AuthLoading extends AuthState {
  const AuthLoading(super.data);
}

final class AuthLoaded extends AuthState {
  const AuthLoaded(super.data);
}

final class AuthFailure extends AuthState {
  const AuthFailure(super.data);
}
