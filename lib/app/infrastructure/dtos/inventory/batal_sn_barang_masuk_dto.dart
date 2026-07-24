class BatalSnBarangMasukDto {
  final int snId;
  final int detailBarangMasukId;

  BatalSnBarangMasukDto({required this.snId, required this.detailBarangMasukId});

  Map<String, dynamic> toJson() {
    return {"sn_id": snId, "detail_barang_masuk_id": detailBarangMasukId};
  }
}
