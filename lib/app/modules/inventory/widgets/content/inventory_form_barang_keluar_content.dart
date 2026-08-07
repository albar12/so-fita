import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '/path.dart';

class InventoryFormBarangKeluarContent extends StatelessWidget {
  const InventoryFormBarangKeluarContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.detailBarangKeluarModel,
    required this.qty,
    required this.noDokument,
    required this.formBarangKeluar,
  });

  final InventoryState state;
  final InventoryCubit cubit;
  final DetailBarangKeluarModel detailBarangKeluarModel;
  final TextEditingController qty;
  final TextEditingController noDokument;
  final GlobalKey<FormState> formBarangKeluar;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: formBarangKeluar,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InputTextStokComponent(
                controller: noDokument,
                title: "No Dokument",
                hintText: "Input No Dokument",
                inputResult: detailBarangKeluarModel.barangKeluarDetailModel.noDokument,
                textInputType: TextInputType.number,
                result: (result) {},
                validator: (result) {
                  return null;
                },
                color: ColorConstant.royallightBlue,
                readOnly: true,
              ),
              SizedBox(height: 10),
              DropdownStokComponent<ProdukBarangKeluarDrop>(
                size: size,
                title: "Produk",
                hintText: "Pilih Produk",
                selectedItem: state.data.submitBarangKeluarModel?.produk?.name,
                data: detailBarangKeluarModel.produkDropdown,
                onItemSelected: (result) {
                  state.data.submitBarangKeluarModel?.produk = result;
                  state.data.submitBarangKeluarModel?.detailBarangKeluarId = result
                      .detailBarangKeluarId
                      .toString();
                  state.data.submitBarangKeluarModel?.serialNumber = null;
                  state.data.submitBarangKeluarModel?.qty = null;
                  cubit.submitBarangKeluarUpdate(state.data.submitBarangKeluarModel!);
                  if (state.data.submitBarangKeluarModel?.produk?.jenisSn == "Ya") {
                    cubit.loadViewSnBarangKeluar(
                      int.parse(state.data.submitBarangKeluarModel?.barangKeluarId ?? "0"),
                    );
                  }

                  if (state.data.submitBarangKeluarModel?.produk?.jenisSn != "Ya") {
                    cubit.loadViewBarangKeluar(
                      int.parse(state.data.submitBarangKeluarModel?.barangKeluarId ?? "0"),
                    );
                  }
                },
                validator: (value) {
                  if (state.data.submitBarangKeluarModel?.produk == null) {
                    return "Produk tidak dapat kosong";
                  }
                  return null;
                },
                color: ColorConstant.royallightBlue,
              ),
              SizedBox(height: 10),
              if (state.data.submitBarangKeluarModel?.produk?.jenisSn == "Ya" &&
                  state.data.submitBarangKeluarModel?.produk != null &&
                  detailBarangKeluarModel.barangKeluarDetailModel.status != "Terima") ...[
                ScanCardStokComponent(
                  title: "Serial Number",
                  hintText: "Input Serial Number",
                  cardScanned: state.data.submitBarangKeluarModel?.serialNumber,
                  result: (value) {
                    if (value.isNotEmpty) {
                      state.data.submitBarangKeluarModel?.serialNumber = value;
                      state.data.submitBarangKeluarModel?.qty = 1;
                      cubit.submitBarangKeluarUpdate(state.data.submitBarangKeluarModel!);
                    }
                  },
                  onSaved: (value) {
                    if (state.data.submitBarangKeluarModel?.produk?.jenisSn == "Ya") {
                      KelengkapanProdukBarangKeluarDto dto = KelengkapanProdukBarangKeluarDto(
                        barangKeluarId: int.parse(
                          state.data.submitBarangKeluarModel?.barangKeluarId ?? '0',
                        ),
                        produkId: state.data.submitBarangKeluarModel?.produk?.id ?? 0,
                        sn: value,
                        spId: int.parse(detailBarangKeluarModel.barangKeluarDetailModel.spId),
                      );
                      cubit.kelengkapanBarangKeluarDialog(dto);
                    }
                  },
                  validator: (value) {
                    if (state.data.submitBarangKeluarModel?.serialNumber == null &&
                        state.data.submitBarangKeluarModel?.produk?.jenisSn == "Ya") {
                      return "Serial Number tidak dapat kosong";
                    }
                    return null;
                  },
                  color: ColorConstant.royallightBlue,
                ),
              ],
              SizedBox(height: 20),
              produkWidget(context, state.data.detailBarangKeluarModel ?? detailBarangKeluarModel),
              if (state.data.submitBarangKeluarModel?.produk?.jenisSn == "Ya" &&
                  state.data.viewSnShow &&
                  (state.data.loadViewSnBarangKeluar != null &&
                      state.data.loadViewSnBarangKeluar!.isNotEmpty)) ...[
                SizedBox(height: 10),
                SizedBox(
                  height: 400,
                  child: DataTable2(
                    columnSpacing: 12,
                    horizontalMargin: 12,
                    minWidth: 600,
                    columns: [
                      DataColumn2(label: Text('SN')),
                      DataColumn(label: Text('Kategori')),
                      DataColumn(label: Text('Produk')),
                      DataColumn(label: Text('Kelengkapan')),
                      if (detailBarangKeluarModel.barangKeluarDetailModel.status != "Terima") ...[
                        DataColumn(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewSnBarangKeluar?.length ?? 0, (
                      index,
                    ) {
                      var loadViewSnBarangKeluarModel = state.data.loadViewSnBarangKeluar?[index];
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewSnBarangKeluarModel?.sn ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangKeluarModel?.kategori ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangKeluarModel?.produk ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangKeluarModel?.kelengkapan ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          if (detailBarangKeluarModel.barangKeluarDetailModel.status !=
                              "Terima") ...[
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  final rootContext = Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).context;

                                  AlertHelper.confirmDialog(
                                    context,
                                    'Hapus SN',
                                    'Apakah anda yakin akan hapus sn?',
                                    onTap: () {
                                      context.loaderOverlay.show();
                                      BatalSnBarangKeluarDto dto = BatalSnBarangKeluarDto(
                                        snBarangKeluarId:
                                            loadViewSnBarangKeluarModel?.snBarangKeluarId ?? 0,
                                        detailBarangKeluarId:
                                            loadViewSnBarangKeluarModel?.detailBarangKeluarId ?? 0,
                                      );
                                      cubit.batalSnBarangKeluar(dto);
                                      Navigator.of(rootContext, rootNavigator: true).pop();
                                    },
                                  );
                                },
                                icon: Icon(Icons.delete, color: ColorConstant.redOrange),
                              ),
                            ),
                          ],
                        ],
                      );
                    }),
                  ),
                ),
              ],
              if (state.data.submitBarangKeluarModel?.produk?.jenisSn != "Ya" &&
                  state.data.viewShow &&
                  (state.data.loadViewBarangKeluar != null &&
                      state.data.loadViewBarangKeluar!.isNotEmpty)) ...[
                SizedBox(height: 10),
                SizedBox(
                  height: 400,
                  child: DataTable2(
                    columnSpacing: 12,
                    horizontalMargin: 12,
                    minWidth: 600,
                    columns: [
                      DataColumn(label: Text('Kategori')),
                      DataColumn(label: Text('Produk')),
                      DataColumn(label: Text('Qty')),
                      DataColumn(label: Text('Qty Input')),
                      if (detailBarangKeluarModel.barangKeluarDetailModel.status != "Terima") ...[
                        DataColumn(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewBarangKeluar?.length ?? 0, (
                      index,
                    ) {
                      var loadViewBarangKeluar = state.data.loadViewBarangKeluar![index];
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewBarangKeluar.kategori,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangKeluar.produk,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangKeluar.qty.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangKeluar.qtyInput.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          if (detailBarangKeluarModel.barangKeluarDetailModel.status !=
                              "Terima") ...[
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  showEditQtyDialog(
                                    size,
                                    context: context,
                                    initialQty: loadViewBarangKeluar.qtyInput ?? 0,
                                    detailBarangKeluarId: loadViewBarangKeluar.detailBarangKeluarId,
                                  );
                                },
                                icon: Icon(Icons.edit, color: ColorConstant.yellowSea),
                              ),
                            ),
                          ],
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget produkWidget(BuildContext context, DetailBarangKeluarModel detailBarangKeluarModel) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Produk :",
            style: FontFamilyConstant.primaryFont.copyWith(
              fontSize: ScaleSize.getAdjustedFontSize(context, 18),
              fontWeight: FontWeight.w500,
              color: ColorConstant.navyBlue,
            ),
          ),
          SizedBox(height: 10),
          Column(
            children: List.generate(detailBarangKeluarModel.produks.length, (index) {
              var produkBarangKeluar = detailBarangKeluarModel.produks[index];
              return Container(
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: ColorConstant.navyBlue, width: 0.5)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.arrow_circle_right_outlined,
                            color: ColorConstant.navyBlue,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Text(
                            produkBarangKeluar.produk,
                            style: FontFamilyConstant.primaryFont.copyWith(
                              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              fontWeight: FontWeight.w500,
                              color: ColorConstant.navyBlue,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${produkBarangKeluar.qty} / ${produkBarangKeluar.qtyInput ?? "0"}",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                          fontWeight: FontWeight.w500,
                          color: ColorConstant.navyBlue,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  /// Membuka dialog edit Qty.
  /// Mengembalikan `int?` (jumlah baru jika disimpan, atau `null` jika dibatalkan).
  Future<int?> showEditQtyDialog(
    Size size, {
    required BuildContext context,
    required int initialQty,
    required int detailBarangKeluarId,
    String title = 'Edit Quantity',
  }) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(text: initialQty.toString());

    return showDialog<int>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          title: Text(
            title,
            style: FontFamilyConstant.primaryFont.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: ScaleSize.getAdjustedFontSize(context, 18),
            ),
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Masukkan jumlah quantity baru:',
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    color: ColorConstant.gray,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    // Tombol Kurang (-)
                    IconButton(
                      onPressed: () {
                        int currentValue = int.tryParse(controller.text) ?? 1;
                        if (currentValue > 1) {
                          controller.text = (currentValue - 1).toString();
                        }
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                      color: Colors.redAccent,
                    ),

                    // TextField Input
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.teal),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Qty tidak boleh kosong';
                          }
                          final parsed = int.tryParse(value);
                          if (parsed == null || parsed <= 0) {
                            return 'Harus > 0';
                          }
                          return null;
                        },
                      ),
                    ),

                    // Tombol Tambah (+)
                    IconButton(
                      onPressed: () {
                        int currentValue = int.tryParse(controller.text) ?? 0;
                        controller.text = (currentValue + 1).toString();
                      },
                      icon: const Icon(Icons.add_circle_outline),
                      color: Colors.teal,
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    width: size.width * 0.2,
                    child: CustomButton(
                      backgroundColor: ColorConstant.redOrange,
                      colorText: ColorConstant.shadesWhite,
                      title: "Batal",
                      onTap: () {
                        Navigator.of(context).pop(null);
                      },
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    width: size.width * 0.2,
                    child: CustomButton(
                      backgroundColor: ColorConstant.navyBlue,
                      colorText: ColorConstant.shadesWhite,
                      title: "Simpan",
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          final rootContext = Navigator.of(context, rootNavigator: true).context;

                          final newQty = int.parse(controller.text);

                          AlertHelper.confirmDialog(
                            context,
                            'Edit Qty',
                            'Apakah anda yakin akan edit qty?',
                            onTap: () {
                              context.loaderOverlay.show();
                              EditQtyBarangKeluarDto dto = EditQtyBarangKeluarDto(
                                qtyInput: newQty,
                                detailBarangKeluarId: detailBarangKeluarId,
                              );
                              cubit.editQtyBarangKeluar(dto);
                              Navigator.of(rootContext, rootNavigator: true).pop();
                              Navigator.of(context).pop(null);
                            },
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
