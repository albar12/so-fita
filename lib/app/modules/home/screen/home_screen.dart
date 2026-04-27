import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '/path.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeCubit _cubit;
  String lastSync = "";
  String version = "";
  RefreshController refreshController = RefreshController();
  HomeModel placeHolder = HomeModel.toEmpty();
  Meta initialMeta = Meta.empty();

  @override
  @override
  Widget build(BuildContext context) {
    // Pastikan status bar dan navigation bar diatur secara eksplisit
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: ColorConstant.darkPurple,
        statusBarIconBrightness: Brightness.light, // ikon putih
        statusBarBrightness: Brightness.dark, // untuk iOS
        systemNavigationBarColor: ColorConstant.shadesWhite,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    return BlocProvider.value(
      value: _cubit,
      child: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          _handleListener(context, state);
        },
        builder: (context, state) {
          return state is HomeLoading
              ? Center(child: CustomLoadingAnimation(colorLoading: ColorConstant.navyBlue))
              : Scaffold(
                  drawerScrimColor: ColorConstant.darkTeal.withOpacity(0.6),
                  appBar: AppBar(
                    backgroundColor: ColorConstant.darkPurple,
                    iconTheme: IconThemeData(color: ColorConstant.shadesWhite),
                    title: Center(
                      child: Text(
                        "Home",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                          color: ColorConstant.shadesWhite,
                        ),
                      ),
                    ),
                  ),
                  drawer: HomeDrawer(cubit: _cubit, state: state, version: version),
                  body: HomeContent(
                    state: state,
                    cubit: _cubit,
                    refreshController: refreshController,
                    onRefresh: onRefresh,
                    lastSync: lastSync,
                    placeHolder: placeHolder,
                  ),
                );
        },
      ),
    );
  }

  void _handleListener(BuildContext context, HomeState state) {
    if (state is HomeFailure && state.data.failure.isSome()) {
      context.loaderOverlay.hide();
      state.data.failure.fold(() {}, (some) {
        if (some.meta.message != "Token telah kadaluwarsa") {
          if (some.meta.message == "Gagal refresh token") {
            snackbarError(
              message: "Session anda sudah habis, silahkan lakukan login ulang untuk melanjutkan",
              context: context,
            );
            _cubit.logout(true);
          } else {
            snackbarError(message: some.meta.message, context: context);
          }
        }
      });
    }

    if (state is HomeLoaded) {
      context.loaderOverlay.hide();
      if (state.data.isLogout) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => AuthScreen()),
          (route) => false,
        );
      }

      if (state.data.getDashboardSuccess) {
        _cubit.getAuthModel();
      }
    }

    if (state is HomeLogoutProcess) {}

    if (state is HomeLoading) {
      context.loaderOverlay.hide();
    }
  }

  void getVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      version = packageInfo.version;
    });
  }

  void onRefresh() {
    _cubit.getDashboard();
    refreshController.refreshCompleted();
  }

  void getLastSync() async {
    var storage = di.get<BaseStorage>();
    var syncTime = await storage.getInt("lastSync");
    setState(() {
      lastSync = timeAgo(syncTime ?? 0);
    });
  }

  @override
  void initState() {
    super.initState();
    _cubit = HomeCubit(
      di.get<HomeRepository>(param1: di.get<HomeRemoteDatasource>(), param2: di.get<AppDatabase>()),
    );

    _cubit.getDashboard();
    getVersion();
    getLastSync();
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }
}
