class EditQtyBarangMasukDto {
  final int qtyInput;
  final int detailBarangMasukId;

  EditQtyBarangMasukDto({required this.qtyInput, required this.detailBarangMasukId});

  Map<String, dynamic> toJson() {
    return {"qty_input": qtyInput, "detail_barang_masuk_id": detailBarangMasukId};
  }
}
