class BatalSnBarangKeluarDto {
  final int snBarangKeluarId;
  final int detailBarangKeluarId;

  BatalSnBarangKeluarDto({required this.snBarangKeluarId, required this.detailBarangKeluarId});

  Map<String, dynamic> toJson() {
    return {
      "sn_barang_keluar_id": snBarangKeluarId,
      "detail_barang_keluar_id": detailBarangKeluarId,
    };
  }
}
