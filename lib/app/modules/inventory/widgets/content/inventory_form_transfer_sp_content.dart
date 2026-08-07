import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loader_overlay/loader_overlay.dart';
import '/path.dart';

class InventoryFormTransferSpContent extends StatelessWidget {
  const InventoryFormTransferSpContent({
    super.key,
    required this.state,
    required this.cubit,
    required this.detailTransferSpModel,
    required this.qty,
    required this.noDokument,
    required this.formTransferSp,
  });

  final InventoryState state;
  final InventoryCubit cubit;
  final DetailTransferSpModel detailTransferSpModel;
  final TextEditingController qty;
  final TextEditingController noDokument;
  final GlobalKey<FormState> formTransferSp;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: formTransferSp,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InputTextStokComponent(
                controller: noDokument,
                title: "No Dokument",
                hintText: "Input No Dokument",
                inputResult: detailTransferSpModel.transferSpDetailModel.noDokument,
                textInputType: TextInputType.number,
                result: (result) {},
                validator: (result) {
                  return null;
                },
                color: ColorConstant.royallightBlue,
                readOnly: true,
              ),
              SizedBox(height: 10),
              DropdownStokComponent<ProdukTransferSpDrop>(
                size: size,
                title: "Produk",
                hintText: "Pilih Produk",
                selectedItem: state.data.submitTransferSpModel?.produk?.name,
                data: detailTransferSpModel.produkDropdown,
                onItemSelected: (result) {
                  state.data.submitTransferSpModel?.produk = result;
                  state.data.submitTransferSpModel?.detailTransferId = result.detailTransferId
                      .toString();
                  state.data.submitTransferSpModel?.serialNumber = null;
                  state.data.submitTransferSpModel?.qty = null;
                  cubit.submitTransferSpUpdate(state.data.submitTransferSpModel!);
                  if (state.data.submitTransferSpModel?.produk?.jenisSn == "Ya") {
                    if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                        detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                        detailTransferSpModel.transferSpDetailModel.status ==
                            "Need Approval Penerimaan" ||
                        detailTransferSpModel.transferSpDetailModel.status == "Done") {
                      cubit.loadViewSnPenerimaan(
                        int.parse(state.data.submitTransferSpModel?.transferId ?? "0"),
                      );
                    } else {
                      cubit.loadViewSnTransferSp(
                        int.parse(state.data.submitTransferSpModel?.transferId ?? "0"),
                      );
                    }
                  }

                  if (state.data.submitTransferSpModel?.produk?.jenisSn != "Ya") {
                    if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                        detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                        detailTransferSpModel.transferSpDetailModel.status ==
                            "Need Approval Penerimaan" ||
                        detailTransferSpModel.transferSpDetailModel.status == "Done") {
                      cubit.loadViewPenerimaan(
                        int.parse(state.data.submitTransferSpModel?.transferId ?? "0"),
                      );
                    } else {
                      cubit.loadViewTransferSp(
                        int.parse(state.data.submitTransferSpModel?.transferId ?? "0"),
                      );
                    }
                  }
                },
                validator: (value) {
                  if (state.data.submitTransferSpModel?.produk == null) {
                    return "Produk tidak dapat kosong";
                  }
                  return null;
                },
                color: ColorConstant.royallightBlue,
              ),
              SizedBox(height: 10),
              if (state.data.submitTransferSpModel?.produk?.jenisSn == "Ya" &&
                  state.data.submitTransferSpModel?.produk != null &&
                  detailTransferSpModel.transferSpDetailModel.status != "Approve" &&
                  detailTransferSpModel.transferSpDetailModel.status != "Done") ...[
                ScanCardStokComponent(
                  title: "Serial Number",
                  hintText: "Input Serial Number",
                  cardScanned: state.data.submitTransferSpModel?.serialNumber,
                  result: (value) {
                    if (value.isNotEmpty) {
                      state.data.submitTransferSpModel?.serialNumber = value;
                      state.data.submitTransferSpModel?.qty = 1;
                      cubit.submitTransferSpUpdate(state.data.submitTransferSpModel!);
                    }
                  },
                  onSaved: (value) {
                    if (state.data.submitTransferSpModel?.produk?.jenisSn == "Ya") {
                      KelengkapanProdukTransferDto dto = KelengkapanProdukTransferDto(
                        transferId: int.parse(state.data.submitTransferSpModel?.transferId ?? '0'),
                        spId: int.parse(detailTransferSpModel.transferSpDetailModel.spId),
                        produkId: state.data.submitTransferSpModel?.produk?.id ?? 0,
                        sn: value,
                      );
                      if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                          detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                          detailTransferSpModel.transferSpDetailModel.status ==
                              "Need Approval Penerimaan") {
                        cubit.kelengkapanProdukPenerimaan(dto);
                      } else {
                        cubit.kelengkapanTransferSpDialog(dto);
                      }
                    }
                  },
                  validator: (value) {
                    if (state.data.submitTransferSpModel?.serialNumber == null &&
                        state.data.submitTransferSpModel?.produk?.jenisSn == "Ya") {
                      return "Serial Number tidak dapat kosong";
                    }
                    return null;
                  },
                  color: ColorConstant.royallightBlue,
                ),
              ],
              SizedBox(height: 20),
              produkWidget(context, state.data.detailTransferSpModel ?? detailTransferSpModel),
              if (state.data.submitTransferSpModel?.produk?.jenisSn == "Ya" &&
                  state.data.viewSnShow &&
                  (state.data.loadViewSnTransferSp != null &&
                      state.data.loadViewSnTransferSp!.isNotEmpty)) ...[
                SizedBox(height: 10),
                SizedBox(
                  height: 400,
                  child: DataTable2(
                    columnSpacing: 12,
                    horizontalMargin: 12,
                    minWidth: 600,
                    columns: [
                      DataColumn2(label: Text('SN')),
                      DataColumn2(label: Text('Kategori')),
                      DataColumn2(label: Text('Produk')),
                      DataColumn2(label: Text('Kelengkapan')),
                      if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                          detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                          detailTransferSpModel.transferSpDetailModel.status ==
                              "Need Approval Penerimaan" ||
                          detailTransferSpModel.transferSpDetailModel.status == "Done") ...[
                        DataColumn2(
                          label: Text('Kelengkapan Terima'),
                          fixedWidth: size.width * 0.4,
                        ),
                      ],
                      if ((detailTransferSpModel.transferSpDetailModel.status != "Approve" &&
                          detailTransferSpModel.transferSpDetailModel.status != "Done")) ...[
                        DataColumn2(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewSnTransferSp?.length ?? 0, (
                      index,
                    ) {
                      var loadViewSnTransferSpModel = state.data.loadViewSnTransferSp?[index];

                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewSnTransferSpModel?.sn ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color:
                                    (detailTransferSpModel.transferSpDetailModel.status ==
                                                "Pengiriman" ||
                                            detailTransferSpModel.transferSpDetailModel.status ==
                                                "Terima Barang") &&
                                        loadViewSnTransferSpModel?.kelengkapan ==
                                            loadViewSnTransferSpModel?.kelengkapanTerima
                                    ? ColorConstant.oceanGreen
                                    : null,
                              ),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnTransferSpModel?.kategori ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnTransferSpModel?.produk ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewSnTransferSpModel?.kelengkapan ?? '',
                              style: FontFamilyConstant.primaryFont.copyWith(
                                color:
                                    (detailTransferSpModel.transferSpDetailModel.status ==
                                                "Pengiriman" ||
                                            detailTransferSpModel.transferSpDetailModel.status ==
                                                "Terima Barang") &&
                                        loadViewSnTransferSpModel?.kelengkapan ==
                                            loadViewSnTransferSpModel?.kelengkapanTerima
                                    ? ColorConstant.oceanGreen
                                    : null,
                              ),
                            ),
                          ),
                          if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                              detailTransferSpModel.transferSpDetailModel.status ==
                                  "Terima Barang" ||
                              detailTransferSpModel.transferSpDetailModel.status ==
                                  "Need Approval Penerimaan" ||
                              detailTransferSpModel.transferSpDetailModel.status == "Done") ...[
                            DataCell(
                              Text(
                                loadViewSnTransferSpModel?.kelengkapanTerima ?? '',
                                style: FontFamilyConstant.primaryFont.copyWith(
                                  color:
                                      (detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Pengiriman" ||
                                              detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Terima Barang") &&
                                          loadViewSnTransferSpModel?.kelengkapan ==
                                              loadViewSnTransferSpModel?.kelengkapanTerima
                                      ? ColorConstant.oceanGreen
                                      : null,
                                ),
                              ),
                            ),
                          ],
                          if ((detailTransferSpModel.transferSpDetailModel.status != "Approve" &&
                              detailTransferSpModel.transferSpDetailModel.status != "Done")) ...[
                            DataCell(
                              (detailTransferSpModel.transferSpDetailModel.status == "Proses" &&
                                              detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Pengiriman" ||
                                          detailTransferSpModel.transferSpDetailModel.status ==
                                              "Terima Barang") &&
                                      loadViewSnTransferSpModel?.kelengkapanTerima != null
                                  ? IconButton(
                                      onPressed: () {
                                        final rootContext = Navigator.of(
                                          context,
                                          rootNavigator: true,
                                        ).context;

                                        AlertHelper.confirmDialog(
                                          context,
                                          detailTransferSpModel.transferSpDetailModel.status ==
                                                      "Pengiriman" ||
                                                  detailTransferSpModel
                                                          .transferSpDetailModel
                                                          .status ==
                                                      "Terima Barang"
                                              ? "Batal Penerimaan"
                                              : 'Hapus SN',
                                          detailTransferSpModel.transferSpDetailModel.status ==
                                                      "Pengiriman" ||
                                                  detailTransferSpModel
                                                          .transferSpDetailModel
                                                          .status ==
                                                      "Terima Barang"
                                              ? 'Apakah anda yakin akan batal penerimaan?'
                                              : 'Apakah anda yakin akan hapus sn?',
                                          onTap: () {
                                            context.loaderOverlay.show();
                                            BatalSnTransferIdDto dto = BatalSnTransferIdDto(
                                              snTransferId:
                                                  loadViewSnTransferSpModel?.snTransferId ?? 0,
                                              detailTransferId:
                                                  loadViewSnTransferSpModel?.detailTransferId ?? 0,
                                            );
                                            if (detailTransferSpModel
                                                        .transferSpDetailModel
                                                        .status ==
                                                    "Pengiriman" ||
                                                detailTransferSpModel
                                                        .transferSpDetailModel
                                                        .status ==
                                                    "Terima Barang") {
                                              cubit.batalSnPenerimaan(dto);
                                            } else {
                                              cubit.batalSnTransferSp(dto);
                                            }
                                            Navigator.of(rootContext, rootNavigator: true).pop();
                                          },
                                        );
                                      },
                                      icon: Icon(Icons.delete, color: ColorConstant.redOrange),
                                    )
                                  : Text(""),
                            ),
                          ],
                        ],
                      );
                    }),
                  ),
                ),
              ],
              if (state.data.submitTransferSpModel?.produk?.jenisSn != "Ya" &&
                  state.data.viewShow &&
                  (state.data.loadViewTransferSp != null &&
                      state.data.loadViewTransferSp!.isNotEmpty)) ...[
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
                      if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                          detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                          detailTransferSpModel.transferSpDetailModel.status ==
                              "Need Approval Penerimaan" ||
                          detailTransferSpModel.transferSpDetailModel.status == "Done") ...[
                        DataColumn(label: Text('Qty Terima')),
                      ],
                      if ((detailTransferSpModel.transferSpDetailModel.status != "Approve" &&
                          detailTransferSpModel.transferSpDetailModel.status != "Done")) ...[
                        DataColumn(label: Text('Aksi')),
                      ],
                    ],
                    rows: List<DataRow>.generate(state.data.loadViewTransferSp?.length ?? 0, (
                      index,
                    ) {
                      var loadViewTransferSp = state.data.loadViewTransferSp![index];
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              loadViewTransferSp.kategori,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewTransferSp.produk,
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewTransferSp.qty.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          DataCell(
                            Text(
                              loadViewTransferSp.qtyInput.toString(),
                              style: FontFamilyConstant.primaryFont.copyWith(),
                            ),
                          ),
                          if (detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                              detailTransferSpModel.transferSpDetailModel.status ==
                                  "Terima Barang" ||
                              detailTransferSpModel.transferSpDetailModel.status ==
                                  "Need Approval Penerimaan" ||
                              detailTransferSpModel.transferSpDetailModel.status == "Done") ...[
                            DataCell(
                              Text(
                                loadViewTransferSp.qtyTerima.toString(),
                                style: FontFamilyConstant.primaryFont.copyWith(),
                              ),
                            ),
                          ],
                          if (detailTransferSpModel.transferSpDetailModel.status != "Approve" &&
                              detailTransferSpModel.transferSpDetailModel.status != "Done") ...[
                            DataCell(
                              (detailTransferSpModel.transferSpDetailModel.status == "Proses" &&
                                                  detailTransferSpModel
                                                          .transferSpDetailModel
                                                          .status ==
                                                      "Pengiriman" ||
                                              detailTransferSpModel.transferSpDetailModel.status ==
                                                  "Terima Barang") &&
                                          loadViewTransferSp.qtyTerima == null ||
                                      loadViewTransferSp.qtyTerima == 0
                                  ? IconButton(
                                      onPressed: () {
                                        showEditQtyDialog(
                                          size,
                                          context: context,
                                          initialQty:
                                              detailTransferSpModel.transferSpDetailModel.status ==
                                                      "Pengiriman" ||
                                                  detailTransferSpModel
                                                          .transferSpDetailModel
                                                          .status ==
                                                      "Terima Barang"
                                              ? loadViewTransferSp.qtyTerima ?? 0
                                              : loadViewTransferSp.qtyInput ?? 0,
                                          detailTransferId: loadViewTransferSp.detailTransferId,
                                        );
                                      },
                                      icon: Icon(Icons.edit, color: ColorConstant.yellowSea),
                                    )
                                  : Text(""),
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

  Widget produkWidget(BuildContext context, DetailTransferSpModel detailTransferSpModel) {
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
            children: List.generate(detailTransferSpModel.produks.length, (index) {
              var produkTransferSp = detailTransferSpModel.produks[index];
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
                            produkTransferSp.produk,
                            style: FontFamilyConstant.primaryFont.copyWith(
                              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                              fontWeight: FontWeight.w500,
                              color: ColorConstant.navyBlue,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${produkTransferSp.qty} / ${produkTransferSp.qtyInput ?? "0"}",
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
    required int detailTransferId,
    String title = 'Edit Quantity',
    String title2 = 'Edit Quantity Terima',
  }) async {
    final formKey = GlobalKey<FormState>();
    final controller = TextEditingController(text: initialQty.toString());

    return showDialog<int>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          title: Text(
            detailTransferSpModel.transferSpDetailModel.status == "Pengiriman" ||
                    detailTransferSpModel.transferSpDetailModel.status == "Terima Barang" ||
                    detailTransferSpModel.transferSpDetailModel.status == "Need Approval Penerimaan"
                ? title2
                : title,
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
                              EditQtyTransferSpDto dto = EditQtyTransferSpDto(
                                qtyInput: newQty,
                                detailTransferId: detailTransferId,
                                transferId: int.parse(
                                  detailTransferSpModel.transferSpDetailModel.transferId,
                                ),
                                status: detailTransferSpModel.transferSpDetailModel.status,
                              );
                              if (detailTransferSpModel.transferSpDetailModel.status ==
                                      "Pengiriman" ||
                                  detailTransferSpModel.transferSpDetailModel.status ==
                                      "Terima Barang") {
                                cubit.editQtyTerima(dto);
                              } else {
                                cubit.editQtyTransferSp(dto);
                              }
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
