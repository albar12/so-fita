import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '/path.dart';

class InventoryFormTransferSpScreen extends StatefulWidget {
  const InventoryFormTransferSpScreen({super.key, required this.detailTransferSpModel});
  final DetailTransferSpModel detailTransferSpModel;
  @override
  State<InventoryFormTransferSpScreen> createState() => _InventoryFormTransferSpScreenState();
}

class _InventoryFormTransferSpScreenState extends State<InventoryFormTransferSpScreen> {
  late InventoryCubit _cubit;
  TextEditingController qty = TextEditingController();
  TextEditingController noDokument = TextEditingController();
  final GlobalKey<FormState> formTransferSp = GlobalKey<FormState>();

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
                MaterialPageRoute(builder: (context) => InventoryTransferSpScreen()),
                (route) => false,
              );
            },
            child: Scaffold(
              backgroundColor: ColorConstant.shadesWhite,
              appBar: AppBar(
                backgroundColor: ColorConstant.darkPurple,
                leading: IconButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => InventoryTransferSpScreen()),
                      (route) => false,
                    );
                  },
                  icon: Icon(Icons.arrow_back, color: ColorConstant.shadesWhite),
                ),
                title: Text(
                  "Form Proses Transfer SP",
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: ScaleSize.getAdjustedFontSize(context, 20),
                    color: ColorConstant.shadesWhite,
                  ),
                ),
              ),
              body: state is InventoryLoading
                  ? Center(
                      child: CustomLoadingAnimation(colorLoading: ColorConstant.royallightBlue),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        return InventoryFormTransferSpContent(
                          state: state,
                          cubit: _cubit,
                          detailTransferSpModel: widget.detailTransferSpModel,
                          qty: qty,
                          noDokument: noDokument,
                          formTransferSp: formTransferSp,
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
        Navigator.pushNamedAndRemoveUntil(context, RouteKeys.introduction, (route) => false);
      }

      if (state.data.inputSnSuccess) {
        snackbarSuccess(message: "SN berhasil diupdate.", context: context);
        _cubit.detailTransferSp(
          int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
        );
      }

      if (state.data.batalSnSuccess) {
        snackbarSuccess(message: "SN berhasil dihapus.", context: context);
        _cubit.detailTransferSp(
          int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
        );
      }

      if (state.data.editQtySuccess) {
        snackbarSuccess(message: "Qty Berhasil Diupdate.", context: context);
        _cubit.detailTransferSp(
          int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
        );
      }

      if (state.data.successDetailtransferSp) {
        if (state.data.submitTransferSpModel?.produk?.jenisSn == "Ya") {
          if (widget.detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
              widget.detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
              widget.detailTransferSpModel.transferSpDetailModel.status ==
                  "Need Approval Penerimaan" ||
              widget.detailTransferSpModel.transferSpDetailModel.status == "Done") {
            _cubit.loadViewSnPenerimaan(
              int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
            );
          } else {
            _cubit.loadViewSnTransferSp(
              int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
            );
          }
        }

        if (state.data.submitTransferSpModel?.produk?.jenisSn != "Ya") {
          if (widget.detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
              widget.detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
              widget.detailTransferSpModel.transferSpDetailModel.status ==
                  "Need Approval Penerimaan" ||
              widget.detailTransferSpModel.transferSpDetailModel.status == "Done") {
            _cubit.loadViewPenerimaan(
              int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
            );
          } else {
            _cubit.loadViewTransferSp(
              int.parse(widget.detailTransferSpModel.transferSpDetailModel.transferId),
            );
          }
        }
      }

      if (state.data.kelengkapanShow) {
        equipmentsDialog(
          context,
          MediaQuery.of(context).size,
          state.data.submitTransferSpModel!,
          state,
          _cubit,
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

    _cubit.submitTransferSPInitial(widget.detailTransferSpModel);
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }

  void equipmentsDialog(
    BuildContext context,
    Size size,
    SubmitTransferSpModel submitTransferSpModel,
    InventoryState state,
    InventoryCubit cubit,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;

        var kelengkapanData = state.data.kelengkapanProduk;

        bool show = true;
        bool incomplete = false;
        final rootContext = Navigator.of(context, rootNavigator: true).context;

        return Center(
          child: SizedBox(
            width: screenWidth / 0.5,
            child: AlertDialog(
              backgroundColor: ColorConstant.shadesWhite,
              contentPadding: const EdgeInsets.all(20),
              title: Center(
                child: Text(
                  "Input Kelengkapan",
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                    fontWeight: FontWeight.w500,
                    color: ColorConstant.navyBlue,
                  ),
                ),
              ),
              content: StatefulBuilder(
                builder: (context, setStateDialog) {
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (kelengkapanData != null && kelengkapanData.isNotEmpty) ...[
                          SizedBox(height: 10),
                          Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(kelengkapanData.length, (index) {
                                return CheckboxStokComponent(
                                  size: size,
                                  title: kelengkapanData[index].name,
                                  value: kelengkapanData[index].value,
                                  result: (result) {
                                    setStateDialog(() {
                                      kelengkapanData[index].value = result;
                                      incomplete = false;
                                    });
                                  },
                                );
                              }),
                            ),
                          ),
                        ],
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(1, (index) {
                              return CheckboxStokComponent(
                                size: size,
                                title: "Tidak ada kelengkapan",
                                value: incomplete,
                                result: (result) {
                                  setStateDialog(() {
                                    incomplete = result;
                                    for (var e in kelengkapanData ?? []) {
                                      e.value = false;
                                    }
                                  });
                                },
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 1,
                              child: CustomButton(
                                backgroundColor: ColorConstant.scarlet,
                                colorText: ColorConstant.shadesWhite,
                                title: "Close",
                                useGradient: false,
                                withShadow: false,
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                radius: 12,
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              flex: 1,
                              child: CustomButton(
                                backgroundColor: ColorConstant.navyBlue,
                                colorText: ColorConstant.shadesWhite,
                                title: "Simpan",
                                useGradient: false,
                                withShadow: false,
                                onTap: () {
                                  final rootContext = Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).context;
                                  if ((kelengkapanData != null &&
                                          kelengkapanData.any((e) => e.value == true)) ||
                                      incomplete == true) {
                                    List<int> values = [];
                                    for (var item in kelengkapanData ?? []) {
                                      if (item.value == true) {
                                        values.add(item.id);
                                      }
                                    }

                                    AlertHelper.confirmDialog(
                                      rootContext,
                                      widget.detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Pengiriman" ||
                                              widget
                                                      .detailTransferSpModel
                                                      .transferSpDetailModel
                                                      .status ==
                                                  "Terima Barang"
                                          ? "Submit Penerimaan"
                                          : 'Submit Transfer SP',
                                      widget.detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Pengiriman" ||
                                              widget
                                                      .detailTransferSpModel
                                                      .transferSpDetailModel
                                                      .status ==
                                                  "Terima Barang"
                                          ? 'Apakah anda yakin akan submit penerimaan?'
                                          : 'Apakah anda yakin akan submit transfer sp?',
                                      onTap: () {
                                        context.loaderOverlay.show();

                                        submitTransferSpModel.kelengkapan = values.join(",");
                                        if (widget
                                                    .detailTransferSpModel
                                                    .transferSpDetailModel
                                                    .status ==
                                                "Pengiriman" ||
                                            widget
                                                    .detailTransferSpModel
                                                    .transferSpDetailModel
                                                    .status ==
                                                "Terima Barang") {
                                          cubit.inputSnPenerimaan(
                                            state.data.submitTransferSpModel!,
                                          );
                                        } else {
                                          cubit.inputSnTransferSP(
                                            state.data.submitTransferSpModel!,
                                          );
                                        }
                                        // cubit.submitBarangMasukUpdate(submitBarangMasukModel);
                                        // Navigator.of(rootContext, rootNavigator: true).pop();
                                        // 1. Tutup Confirm Dialog
                                        Navigator.of(rootContext, rootNavigator: true).pop();

                                        // 2. Tutup Equipments Dialog (Dialog Utama)
                                        Navigator.of(context).pop();
                                      },
                                    );
                                  } else {
                                    AlertHelper.errorDialog(
                                      context,
                                      "Error",
                                      "Beberapa data masih kosong. Harap periksa kembali data yang anda input.",
                                    );
                                  }
                                },
                                radius: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
