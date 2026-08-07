class KelengkapanProdukBarangKeluarDto {
  final int produkId;
  final int barangKeluarId;
  final String sn;
  final int spId;

  KelengkapanProdukBarangKeluarDto({
    required this.produkId,
    required this.barangKeluarId,
    required this.sn,
    required this.spId,
  });

  Map<String, dynamic> toJson() {
    return {"produk_id": produkId, "barang_keluar_id": barangKeluarId, "sn": sn, "sp_id": spId};
  }
}
