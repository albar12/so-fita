import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '/path.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key, this.syncReport});

  final List<Map<String, dynamic>>? syncReport;

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  late InventoryCubit _cubit;
  String lastSync = "";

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

              _onBackPressed(context);
            },
            child: Scaffold(
              appBar: AppBar(
                backgroundColor: ColorConstant.darkPurple,
                title: Text(
                  "Inventory",
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                    color: ColorConstant.shadesWhite,
                  ),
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
                        return InventoryContent(state: state, cubit: _cubit, lastSync: lastSync);
                      },
                    ),
            ),
          );
        },
      ),
    );
  }

  void _handleListener(BuildContext context, InventoryState state) {
    if (state is InventoryFailure && state.data.failure.isSome()) {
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

    if (state is InventoryLoading) {}

    if (state is InventoryLoaded) {
      if (state.data.isLogout) {
        Navigator.pushNamedAndRemoveUntil(context, RouteKeys.introduction, (route) => false);
      }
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
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }

  void getLastSync() async {
    var storage = di.get<BaseStorage>();
    var syncTime = await storage.getInt("lastSyncStok");
    setState(() {
      lastSync = syncTime != null ? timeAgo(syncTime) : "Belum Syncron";
    });
  }

  Future<bool?> _onBackPressed(BuildContext context) async {
    final size = MediaQuery.sizeOf(context);
    await AwesomeDialog(
      context: context,
      width: size.width > 768 ? size.width * 0.7 : null,
      dialogType: DialogType.question,
      headerAnimationLoop: true,
      animType: AnimType.topSlide,
      showCloseIcon: true,
      closeIcon: const Icon(Icons.close),
      title: 'Keluar',
      padding: const EdgeInsets.all(8),
      dialogBackgroundColor: ColorConstant.shadesWhite,
      btnOkColor: ColorConstant.electricViolet,
      btnCancelColor: ColorConstant.crimson,
      desc: 'Apakah Anda ingin menutup aplikasi atau tetap melanjutkan?',
      btnCancelOnPress: () {},
      onDismissCallback: (type) {
        debugPrint('Dialog Dismiss from callback $type');
      },
      btnOkOnPress: () {
        if (context.mounted) {
          exit(0);
        }
      },
    ).show();

    return Future.value(false);
  }
}
