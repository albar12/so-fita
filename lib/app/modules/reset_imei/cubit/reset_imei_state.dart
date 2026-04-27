part of 'reset_imei_cubit.dart';

class ResetImeiStateData extends Equatable {
  final Option<BaseResponseFailure> failure;
  final Meta? meta;
  final bool resetSuccess;

  const ResetImeiStateData({this.failure = const None(), this.meta, this.resetSuccess = false});

  @override
  List<Object?> get props => [failure, meta, resetSuccess];

  ResetImeiStateData copyWith({
    Option<BaseResponseFailure>? failure,
    Meta? meta,
    bool? resetSuccess,
  }) {
    return ResetImeiStateData(
      failure: failure ?? this.failure,
      meta: meta ?? this.meta,
      resetSuccess: resetSuccess ?? this.resetSuccess,
    );
  }

  @override
  String toString() => 'ResetImeiStateData(failure: $failure)';
}

sealed class ResetImeiState extends Equatable {
  final ResetImeiStateData data;
  const ResetImeiState(this.data);

  @override
  List<Object> get props => [data];
}

final class ResetImeiInitial extends ResetImeiState {
  const ResetImeiInitial() : super(const ResetImeiStateData());
}

final class ResetImeiLoading extends ResetImeiState {
  const ResetImeiLoading(super.data);
}

final class ResetImeiLoadData extends ResetImeiState {
  const ResetImeiLoadData(super.data);
}

final class ResetImeiLoaded extends ResetImeiState {
  const ResetImeiLoaded(super.data);
}

final class ResetImeiFailure extends ResetImeiState {
  const ResetImeiFailure(super.data);
}
