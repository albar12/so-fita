import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '/path.dart';

class InventoryBarangMasukScreen extends StatefulWidget {
  const InventoryBarangMasukScreen({super.key});

  @override
  State<InventoryBarangMasukScreen> createState() => _InventoryBarangMasukScreenState();
}

class _InventoryBarangMasukScreenState extends State<InventoryBarangMasukScreen> {
  late InventoryCubit _cubit;
  RefreshController refreshController = RefreshController();
  Meta initMetaSo = Meta.empty();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocConsumer<InventoryCubit, InventoryState>(
        listener: (context, state) {
          _handleListener(context, state);
        },
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              if (didPop) {
                return;
              }

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => InventoryScreen()),
                (route) => false,
              );
            },
            child: Scaffold(
              backgroundColor: ColorConstant.shadesWhite,
              appBar: AppBar(
                backgroundColor: ColorConstant.darkPurple,
                title: Text(
                  "Barang Masuk",
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                    color: ColorConstant.shadesWhite,
                  ),
                ),
                leading: IconButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventoryScreen()),
                      (route) => false,
                    );
                  },
                  icon: Icon(Icons.arrow_back, color: ColorConstant.shadesWhite),
                ),
              ),
              body: state is InventoryLoading
                  ? Center(
                      child: CustomLoadingAnimation(colorLoading: ColorConstant.royallightBlue),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        return InventoryBarangMasukContent(
                          state: state,
                          cubit: _cubit,
                          refreshController: refreshController,
                          onRefresh: onRefresh,
                          onLoading: onLoading,
                        );
                      },
                    ),
            ),
          );
        },
      ),
    );
  }

  void _handleListener(BuildContext context, InventoryState state) {
    final rootContext = Navigator.of(context, rootNavigator: true).context;
    if (state is InventoryFailure && state.data.failure.isSome()) {
      context.loaderOverlay.hide();
      state.data.failure.fold(() {}, (some) {
        if (some.meta.message != "Token sudah kadaluarsa") {
          if (some.meta.message == "Gagal refresh token") {
            snackbarError(
              message: "Session anda sudah habis, silahkan lakukan login ulang untuk melanjutkan",
              context: context,
            );
          } else {
            snackbarError(message: some.meta.message, context: context);
          }
        } else {
          _cubit.logout(true);
        }
      });
    }

    if (state is InventoryLoaded) {
      context.loaderOverlay.hide();
      if (state.data.isLogout) {
        Navigator.pushNamedAndRemoveUntil(context, RouteKeys.auth, (route) => false);
      }

      if (state.data.successDetailBarangMasuk) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => InventoryFormBarangMasukScreen(
              detailBarangMasukModel: state.data.detailBarangMasukModel!,
            ),
          ),
          (route) => false,
        );
      }
    }

    if (state is InventoryLoading) {
      if (state.data.successGetBatchs) {}
    }

    if (state is InventoryDetailProcess) {
      context.loaderOverlay.show();
    }
  }

  @override
  void initState() {
    super.initState();
    _cubit = InventoryCubit(
      di.get<InventoryRepository>(
        param1: di.get<InventoryRemoteDatasource>(),
        param2: di.get<AppDatabase>(),
      ),
      di.get<HomeRepository>(param1: di.get<HomeRemoteDatasource>(), param2: di.get<AppDatabase>()),
    );

    _cubit.barangMasuk(initMetaSo);
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }

  void onRefresh() {
    Meta initMetaSo = Meta.empty();
    _cubit.barangMasuk(initMetaSo);
    refreshController.refreshCompleted();
  }

  void onLoading() {
    var meta = Meta(
      message: "",
      page: (_cubit.state.data.metaSo?.page ?? 1) + 1,
      perPage: _cubit.state.data.metaSo?.perPage,
    );
    _cubit.loadBarangMasuk(meta);
    refreshController.loadComplete();
  }
}
