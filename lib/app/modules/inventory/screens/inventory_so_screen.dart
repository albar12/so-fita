import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '/path.dart';

class InventorySoScreen extends StatefulWidget {
  const InventorySoScreen({super.key});

  @override
  State<InventorySoScreen> createState() => _InventorySoScreenState();
}

class _InventorySoScreenState extends State<InventorySoScreen> {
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
                  "Stok Opname",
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
                actions: [
                  IconButton(
                    onPressed: () {
                      final rootContext = Navigator.of(context, rootNavigator: true).context;

                      Future.delayed(const Duration(milliseconds: 100), () {
                        AlertHelper.confirmDialog(
                          rootContext, // 👈 pakai root context
                          "Logout",
                          "Apakah anda yakin akan logout? anda akan perlu login kembali untuk menggunakan aplikasi",
                          onTap: () {
                            Navigator.of(rootContext, rootNavigator: true).pop(); // tutup dialog

                            if (rootContext.mounted) {
                              rootContext.loaderOverlay.show();
                              _cubit.logout(null);
                            }
                          },
                        );
                      });
                    },
                    icon: Icon(Icons.logout, color: ColorConstant.shadesWhite),
                  ),
                ],
              ),
              body: state is InventoryLoading
                  ? Center(
                      child: CustomLoadingAnimation(colorLoading: ColorConstant.royallightBlue),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        return InventorySoContent(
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
        if (some.meta.message != "Token telah kadaluwarsa") {
          if (some.meta.message == "Gagal refresh token") {
            snackbarError(
              message: "Session anda sudah habis, silahkan lakukan login ulang untuk melanjutkan",
              context: context,
            );
          } else {
            snackbarError(message: some.meta.message, context: context);
          }
        }
      });
    }

    if (state is InventoryLoaded) {
      context.loaderOverlay.hide();
      if (state.data.isLogout) {
        Navigator.pushNamedAndRemoveUntil(context, RouteKeys.auth, (route) => false);
      }

      if (state.data.successGetDetailBatch) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => InventoryFormSoScreen(batchUserModel: state.data.batchUserModel!),
          ),
          (route) => false,
        );
      }
    }

    if (state is InventoryLoading) {
      if (state.data.successGetBatchs) {}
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

    _cubit.batchsSO(initMetaSo);
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }

  void onRefresh() {
    Meta initMetaSo = Meta.empty();
    _cubit.batchsSO(initMetaSo);
    refreshController.refreshCompleted();
  }

  void onLoading() {
    var meta = Meta(
      message: "",
      page: (_cubit.state.data.metaSo?.page ?? 1) + 1,
      perPage: _cubit.state.data.metaSo?.perPage,
    );
    _cubit.loadBatchSo(meta);
    refreshController.loadComplete();
  }
}
