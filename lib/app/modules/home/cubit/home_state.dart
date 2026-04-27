part of 'home_cubit.dart';

class HomeStateData extends Equatable {
  final Option<BaseResponseFailure> failure;
  final bool getDashboardSuccess;
  final bool isLogout;
  final HomeModel? homeModel;
  final AuthModel? authModel;
  final List<JobOrderModel>? jobsOffline;

  const HomeStateData({
    this.failure = const None(),
    this.getDashboardSuccess = false,
    this.isLogout = false,
    this.homeModel,
    this.authModel,
    this.jobsOffline,
  });

  @override
  List<Object?> get props => [
    failure,
    getDashboardSuccess,
    isLogout,
    homeModel,
    authModel,
    jobsOffline,
  ];

  HomeStateData copyWith({
    Option<BaseResponseFailure>? failure,
    bool? getDashboardSuccess,
    bool? isLogout,
    HomeModel? homeModel,
    AuthModel? authModel,
    List<JobOrderModel>? jobsOffline,
  }) {
    return HomeStateData(
      failure: failure ?? this.failure,
      getDashboardSuccess: getDashboardSuccess ?? this.getDashboardSuccess,
      isLogout: isLogout ?? this.isLogout,
      homeModel: homeModel ?? this.homeModel,
      authModel: authModel ?? this.authModel,
      jobsOffline: jobsOffline ?? this.jobsOffline,
    );
  }

  @override
  String toString() =>
      'HomeStateData(failure: $failure, getDashboardSuccess: $getDashboardSuccess, homeModel: $homeModel)';
}

sealed class HomeState extends Equatable {
  final HomeStateData data;
  const HomeState(this.data);

  @override
  List<Object> get props => [data];
}

final class HomeInitial extends HomeState {
  const HomeInitial() : super(const HomeStateData());
}

final class HomeLoading extends HomeState {
  const HomeLoading(super.data);
}

final class HomeLoaded extends HomeState {
  const HomeLoaded(super.data);
}

final class HomeFailure extends HomeState {
  const HomeFailure(super.data);
}

final class HomeLogoutProcess extends HomeState {
  const HomeLogoutProcess(super.data);
}
