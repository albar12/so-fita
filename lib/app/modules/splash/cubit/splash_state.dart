part of 'splash_cubit.dart';

class SplashStateData extends Equatable {
  final Option<BaseResponseFailure> error;
  final bool isLogin;
  final bool loadingFinish;

  const SplashStateData({
    this.error = const None(),
    this.isLogin = false,
    this.loadingFinish = false,
  });

  SplashStateData copyWith({
    Option<BaseResponseFailure>? error,
    bool? isLogin,
    bool? loadingFinish,
  }) {
    return SplashStateData(
      error: error ?? this.error,
      isLogin: isLogin ?? this.isLogin,
      loadingFinish: loadingFinish ?? this.loadingFinish,
    );
  }

  @override
  List<Object> get props => [error, isLogin, loadingFinish];
}

sealed class SplashState extends Equatable {
  final SplashStateData data;
  const SplashState(this.data);

  @override
  List<Object> get props => [data];
}

final class SplashInitial extends SplashState {
  const SplashInitial() : super(const SplashStateData());
}

final class SplashLoading extends SplashState {
  const SplashLoading(super.data);
}

final class SplashLoaded extends SplashState {
  const SplashLoaded(super.data);
}

final class SplashFailure extends SplashState {
  const SplashFailure(super.data);
}

final class SplashCheckSync extends SplashState {
  const SplashCheckSync(super.data);
}
