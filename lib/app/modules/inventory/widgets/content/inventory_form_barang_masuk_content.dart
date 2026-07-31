import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '/path.dart';

class InventoryFormBarangMasukContent extends StatelessWidget {
  const InventoryFormBarangMasukContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.detailBarangMasukModel,
    required this.qty,
    required this.noDokument,
    required this.formBarangMasuk,
  });

  final InventoryState state;
  final InventoryCubit cubit;
  final DetailBarangMasukModel detailBarangMasukModel;
  final TextEditingController qty;
  final TextEditingController noDokument;
  final GlobalKey<FormState> formBarangMasuk;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: formBarangMasuk,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InputTextStokComponent(
                controller: noDokument,
                title: "No Dokument",
                hintText: "Input No Dokument",
                inputResult: detailBarangMasukModel.barangMasukDetailModel.noDokument,
                textInputType: TextInputType.number,
                result: (result) {},
                validator: (result) {
                  return null;
                },
                color: ColorConstant.royallightBlue,
                readOnly: true,
              ),
              SizedBox(height: 10),
              DropdownStokComponent<ProdukBarangMasukDrop>(
                size: size,
                title: "Produk",
                hintText: "Pilih Produk",
                selectedItem: state.data.submitBarangMasukModel?.produk?.name,
                data: detailBarangMasukModel.produkDropdown,
                onItemSelected: (result) {
                  state.data.submitBarangMasukModel?.produk = result;
                  state.data.submitBarangMasukModel?.detailBarangMasukId = result
                      .detailBarangMasukId
                      .toString();
                  state.data.submitBarangMasukModel?.serialNumber = null;
                  state.data.submitBarangMasukModel?.qty = null;
                  cubit.submitBarangMasukUpdate(state.data.submitBarangMasukModel!);
                  if (state.data.submitBarangMasukModel?.produk?.jenisSn == "Ya") {
                    cubit.loadViewSnBarangMasuk(
                      int.parse(state.data.submitBarangMasukModel?.barangMasukId ?? "0"),
                    );
                  }

                  if (state.data.submitBarangMasukModel?.produk?.jenisSn != "Ya") {
                    cubit.loadViewBarangMasuk(
                      int.parse(state.data.submitBarangMasukModel?.barangMasukId ?? "0"),
                    );
                  }
                },
                validator: (value) {
                  if (state.data.submitBarangMasukModel?.produk == null) {
                    return "Produk tidak dapat kosong";
                  }
                  return null;
                },
                color: ColorConstant.royallightBlue,
              ),
              SizedBox(height: 10),
              if (state.data.submitBarangMasukModel?.produk?.jenisSn == "Ya" &&
                  state.data.submitBarangMasukModel?.produk != null &&
                  detailBarangMasukModel.barangMasukDetailModel.status != "Approve") ...[
                ScanCardStokComponent(
                  title: "Serial Number",
                  hintText: "Input Serial Number",
                  cardScanned: state.data.submitBarangMasukModel?.serialNumber,
                  result: (value) {
                    if (value.isNotEmpty) {
                      state.data.submitBarangMasukModel?.serialNumber = value;
                      state.data.submitBarangMasukModel?.qty = 1;
                      cubit.submitBarangMasukUpdate(state.data.submitBarangMasukModel!);
                    }
                  },
                  onSaved: (value) {
                    if (state.data.submitBarangMasukModel?.produk?.jenisSn == "Ya") {
                      KelengkapanProdukDto dto = KelengkapanProdukDto(
                        barangMasukId: int.parse(
                          state.data.submitBarangMasukModel?.barangMasukId ?? '0',
                        ),
                        produkId: state.data.submitBarangMasukModel?.produk?.id ?? 0,
                        sn: value,
                      );
                      cubit.kelengkapanBarangMasukDialog(dto);
                    }
                  },
                  validator: (value) {
                    if (state.data.submitBarangMasukModel?.serialNumber == null &&
                        state.data.submitBarangMasukModel?.produk?.jenisSn == "Ya") {
                      return "Serial Number tidak dapat kosong";
                    }
                    return null;
                  },
                  color: ColorConstant.royallightBlue,
                ),
              ],
              SizedBox(height: 20),
              produkWidget(context, state.data.detailBarangMasukModel ?? detailBarangMasukModel),
              if (state.data.submitBarangMasukModel?.produk?.jenisSn == "Ya" &&
                  state.data.viewSnShow &&
                  (state.data.loadViewSnBarangMasuk != null &&
                      state.data.loadViewSnBarangMasuk!.isNotEmpty)) ...[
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
                      if (detailBarangMasukModel.barangMasukDetailModel.status != "Approve") ...[
                        DataColumn(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewSnBarangMasuk?.length ?? 0, (
                      index,
                    ) {
                      var loadViewSnBarangMasukModel = state.data.loadViewSnBarangMasuk?[index];
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewSnBarangMasukModel?.sn ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangMasukModel?.kategori ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangMasukModel?.produk ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnBarangMasukModel?.kelengkapan ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          if (detailBarangMasukModel.barangMasukDetailModel.status !=
                              "Approve") ...[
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
                                      BatalSnBarangMasukDto dto = BatalSnBarangMasukDto(
                                        snId: loadViewSnBarangMasukModel?.snId ?? 0,
                                        detailBarangMasukId:
                                            loadViewSnBarangMasukModel?.detailBarangMasukId ?? 0,
                                      );
                                      cubit.batalSnBarangMasuk(dto);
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
              if (state.data.submitBarangMasukModel?.produk?.jenisSn != "Ya" &&
                  state.data.viewShow &&
                  (state.data.loadViewBarangMasuk != null &&
                      state.data.loadViewBarangMasuk!.isNotEmpty)) ...[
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
                      if (detailBarangMasukModel.barangMasukDetailModel.status != "Approve") ...[
                        DataColumn(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewBarangMasuk?.length ?? 0, (
                      index,
                    ) {
                      var loadViewBarangMasuk = state.data.loadViewBarangMasuk![index];
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewBarangMasuk.kategori,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangMasuk.produk,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangMasuk.qty.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewBarangMasuk.qtyInput.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          if (detailBarangMasukModel.barangMasukDetailModel.status !=
                              "Approve") ...[
                            DataCell(
                              IconButton(
                                onPressed: () {
                                  showEditQtyDialog(
                                    size,
                                    context: context,
                                    initialQty: loadViewBarangMasuk.qtyInput ?? 0,
                                    detailBarangMasukId: loadViewBarangMasuk.detailBarangMasukId,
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

  Widget produkWidget(BuildContext context, DetailBarangMasukModel detailBarangMasukModel) {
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
            children: List.generate(detailBarangMasukModel.produks.length, (index) {
              var produkBarangMasuk = detailBarangMasukModel.produks[index];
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
                            produkBarangMasuk.produk,
                            style: FontFamilyConstant.primaryFont.copyWith(
                              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              fontWeight: FontWeight.w500,
                              color: ColorConstant.navyBlue,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${produkBarangMasuk.qty} / ${produkBarangMasuk.qtyInput ?? "0"}",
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
    required int detailBarangMasukId,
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
                              EditQtyBarangMasukDto dto = EditQtyBarangMasukDto(
                                qtyInput: newQty,
                                detailBarangMasukId: detailBarangMasukId,
                              );
                              cubit.editQtyBarangMasuk(dto);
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
