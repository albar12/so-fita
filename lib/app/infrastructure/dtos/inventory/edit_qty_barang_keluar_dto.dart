class EditQtyBarangKeluarDto {
  final int qtyInput;
  final int detailBarangKeluarId;

  EditQtyBarangKeluarDto({required this.qtyInput, required this.detailBarangKeluarId});

  Map<String, dynamic> toJson() {
    return {"qty_input": qtyInput, "detail_barang_keluar_id": detailBarangKeluarId};
  }
}
