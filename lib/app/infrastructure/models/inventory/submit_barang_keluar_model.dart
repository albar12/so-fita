import '/path.dart';

class SubmitBarangKeluarModel {
  late String barangKeluarId;
  late String noDokument;
  late String spId;
  late String bankId;
  late String? detailBarangKeluarId;
  late ProdukBarangKeluarDrop? produk;
  late String? serialNumber;
  late String? kelengkapan;
  late String? teknisiId;
  late int? qty;

  SubmitBarangKeluarModel({
    required this.barangKeluarId,
    required this.noDokument,
    required this.spId,
    required this.bankId,
    this.detailBarangKeluarId,
    this.produk,
    this.serialNumber,
    this.kelengkapan,
    this.teknisiId,
    this.qty,
  });

  Map<String, dynamic> toJson() {
    return {
      "barang_keluar_id": barangKeluarId,
      "sp_id": spId,
      "bank_id": bankId,
      "detail_barang_keluar_id": detailBarangKeluarId,
      "no_dokument": noDokument,
      "produk_id": produk?.id,
      "sn": serialNumber,
      "kelengkapan": kelengkapan,
      "teknisi_id": teknisiId,
    };
  }
}
