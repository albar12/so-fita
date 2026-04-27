import 'package:flutter/material.dart';
import '/path.dart';

class InventoryFormSoContent extends StatelessWidget {
  const InventoryFormSoContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.batchUserModel,
    required this.qty,
    required this.formStokOpname,
  });

  final InventoryState state;
  final InventoryCubit cubit;
  final BatchUserModel batchUserModel;
  final TextEditingController qty;
  final GlobalKey<FormState> formStokOpname;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: formStokOpname,
          child: Column(
            children: [
              DropdownStokComponent<ProductModel>(
                size: size,
                title: "Produk",
                hintText: "Pilih Produk",
                selectedItem: state.data.stokOpnameModel?.product?.name,
                data: batchUserModel.product,
                onItemSelected: (result) {
                  state.data.stokOpnameModel?.product = result;
                  state.data.stokOpnameModel?.serialNumber = null;
                  state.data.stokOpnameModel?.qty = null;
                  cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                },
                validator: (value) {
                  if (state.data.stokOpnameModel?.product == null) {
                    return "Produk tidak dapat kosong";
                  }
                  return null;
                },
                color: ColorConstant.royallightBlue,
              ),
              SizedBox(height: 10),
              if (state.data.stokOpnameModel?.product?.snType == true &&
                  state.data.stokOpnameModel?.product != null) ...[
                ScanCardStokComponent(
                  title: "Serial Number",
                  hintText: "Input Serial Number",
                  cardScanned: state.data.stokOpnameModel?.serialNumber,
                  result: (value) {
                    if (value.isNotEmpty) {
                      state.data.stokOpnameModel?.serialNumber = value;
                      state.data.stokOpnameModel?.qty = "1";
                      cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                    }
                  },
                  validator: (value) {
                    if (state.data.stokOpnameModel?.serialNumber == null &&
                        state.data.stokOpnameModel?.product?.snType == true) {
                      return "Serial Number tidak dapat kosong";
                    }
                    return null;
                  },
                  color: ColorConstant.royallightBlue,
                ),
              ],
              if (state.data.stokOpnameModel?.product?.snType != true &&
                  state.data.stokOpnameModel?.product != null) ...[
                InputTextStokComponent(
                  controller: qty,
                  title: "Jumlah (Qty)",
                  hintText: "Input Jumlah (Qty)",
                  inputResult: state.data.stokOpnameModel?.qty,
                  textInputType: TextInputType.number,
                  result: (result) {
                    state.data.stokOpnameModel?.qty = result;
                    cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                  },
                  validator: (result) {
                    if (qty.text.isEmpty) {
                      return "Jumlah (Qty) tidak dapat kosong";
                    }
                    return null;
                  },
                  color: ColorConstant.royallightBlue,
                ),
              ],
              SizedBox(height: 10),
              ImagePickerStokComponent<StokOpnameImagesModel>(
                title: "Foto Stok Opname",
                color: ColorConstant.royallightBlue,
                imagesResult: state.data.stokOpnameModel?.imagePath,
                result: (value) {
                  if (state.data.stokOpnameModel?.imagePath != null &&
                      state.data.stokOpnameModel!.imagePath!.isNotEmpty) {
                    List<StokOpnameImagesModel> images = [];
                    var lastData = state.data.stokOpnameModel!.imagePath!.last;
                    var getLastId = lastData.id.split("_");
                    var lastId = int.parse(getLastId[0]) + 1;
                    for (var data in value) {
                      var image = StokOpnameImagesModel(
                        id: "${lastId}_image_${state.data.stokOpnameModel?.idBatch}",
                        file: data,
                        idBatch: state.data.stokOpnameModel?.idBatch ?? 0,
                      );
                      images.add(image);
                    }
                    state.data.stokOpnameModel!.imagePath!.addAll(images);
                    cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                  } else {
                    List<StokOpnameImagesModel> images = [];
                    int index = 0;
                    for (var data in value) {
                      var image = StokOpnameImagesModel(
                        id: "${index}_image_${state.data.stokOpnameModel?.idBatch}",
                        file: data,
                        idBatch: state.data.stokOpnameModel?.idBatch ?? 0,
                      );
                      images.add(image);
                      index++;
                    }
                    state.data.stokOpnameModel!.imagePath!.addAll(images);
                    cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                  }
                },
                onRemove: (value) {
                  state.data.stokOpnameModel!.imagePath!.remove(value);
                  cubit.stokOpnameUpdate(state.data.stokOpnameModel!);
                },
                validator: (value) {
                  if (batchUserModel.imageMandatory == true &&
                      (state.data.stokOpnameModel?.imagePath == null ||
                          state.data.stokOpnameModel!.imagePath!.isEmpty)) {
                    return "Miniminal 1 foto harus di unggah";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              SizedBox(
                width: size.width,
                child: CustomButton(
                  backgroundColor: ColorConstant.tealBlue,
                  colorText: ColorConstant.shadesWhite,
                  title: "Submit",
                  isLoading: state is InventoryProcessing,
                  useGradient: false,
                  withShadow: false,
                  onTap: () {
                    final rootContext = Navigator.of(context, rootNavigator: true).context;
                    if (formStokOpname.currentState!.validate()) {
                      AlertHelper.confirmDialog(
                        context,
                        'Submit Stok Opname',
                        'Apakah anda yakin akan submit stok opname?',
                        onTap: () {
                          // context.loaderOverlay.show();
                          cubit.submitSo(state.data.stokOpnameModel!);
                          Navigator.of(rootContext, rootNavigator: true).pop();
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
        ),
      ),
    );
  }
}
