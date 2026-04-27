import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';

import '/path.dart';

class InventoryFormSoScreen extends StatefulWidget {
  const InventoryFormSoScreen({super.key, required this.batchUserModel});
  final BatchUserModel batchUserModel;
  @override
  State<InventoryFormSoScreen> createState() => _InventoryFormSoScreenState();
}

class _InventoryFormSoScreenState extends State<InventoryFormSoScreen> {
  late InventoryCubit _cubit;
  TextEditingController qty = TextEditingController();
  final GlobalKey<FormState> formStokOpname = GlobalKey<FormState>();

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
                MaterialPageRoute(builder: (context) => InventorySoScreen()),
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
                      MaterialPageRoute(builder: (context) => InventorySoScreen()),
                      (route) => false,
                    );
                  },
                  icon: Icon(Icons.arrow_back, color: ColorConstant.shadesWhite),
                ),
                title: Text(
                  "Form Stok Opname",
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
                        return InventoryFormSoContent(
                          state: state,
                          cubit: _cubit,
                          batchUserModel: widget.batchUserModel,
                          qty: qty,
                          formStokOpname: formStokOpname,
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

      if (state.data.successSubmitSo) {
        snackbarSuccess(message: "Berhasil Submit Stok Opname", context: context);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => InventoryFormSoScreen(batchUserModel: widget.batchUserModel),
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

    _cubit.stokOpnameInitial(widget.batchUserModel);
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }
}
