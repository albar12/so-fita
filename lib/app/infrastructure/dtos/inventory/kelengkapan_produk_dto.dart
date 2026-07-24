class KelengkapanProdukDto {
  final int produkId;
  final int barangMasukId;
  final String sn;

  KelengkapanProdukDto({required this.produkId, required this.barangMasukId, required this.sn});

  Map<String, dynamic> toJson() {
    return {"produk_id": produkId, "barang_masuk_id": barangMasukId, "sn": sn};
  }
}
