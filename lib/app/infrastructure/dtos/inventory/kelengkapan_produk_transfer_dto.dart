class KelengkapanProdukTransferDto {
  final int transferId;
  final int produkId;
  final int spId;
  final String sn;

  KelengkapanProdukTransferDto({
    required this.transferId,
    required this.produkId,
    required this.spId,
    required this.sn,
  });

  Map<String, dynamic> toJson() {
    return {"transfer_id": transferId, "produk_id": produkId, "sp_id": spId, "sn": sn};
  }
}
