class TransferRequestDto {
  final String transferDate;
  final int teknisi;
  final String transferAddress;
  final int produkId;
  final String tipe;
  final String? serialNumber;
  final String? equipments;
  final int qty;

  TransferRequestDto({
    required this.transferDate,
    required this.teknisi,
    required this.transferAddress,
    required this.produkId,
    required this.tipe,
    this.serialNumber,
    this.equipments,
    required this.qty,
  });

  Map<String, dynamic> toJson() {
    return {
      "tgl_transfer": transferDate,
      "teknisi_baru": teknisi,
      "alamat_transfer": transferAddress,
      "produk_id": produkId,
      "tipe": tipe,
      "sn": serialNumber,
      "kelengkapan": equipments,
      "qty": qty,
    };
  }
}
