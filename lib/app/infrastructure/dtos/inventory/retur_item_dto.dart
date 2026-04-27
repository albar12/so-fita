class ReturItemDto {
  final String idRetur;
  final int vendorId;
  final int spId;
  final int returTypeId;
  final String tipe;
  final int produkId;
  final int qty;
  final String? serialNumber;
  final String? equipments;
  final String note;
  final int bankId;

  ReturItemDto({
    required this.idRetur,
    required this.vendorId,
    required this.spId,
    required this.returTypeId,
    required this.tipe,
    required this.produkId,
    required this.qty,
    this.serialNumber,
    this.equipments,
    required this.note,
    required this.bankId,
  });

  Map<String, dynamic> toJson() {
    return {
      "id_retur": idRetur,
      "vendor_id": vendorId,
      "sp_id": spId,
      "retur_type_id": returTypeId,
      "tipe": tipe,
      "produk_id": produkId,
      "qty": qty,
      "serial_number": serialNumber,
      "kelengkapan": equipments,
      "note": note,
      "bank_id": bankId,
    };
  }
}
