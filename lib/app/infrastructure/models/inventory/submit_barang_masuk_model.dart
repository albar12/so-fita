import '/path.dart';

class SubmitBarangMasukModel {
  late String barangMasukId;
  late String noDokument;
  late String spId;
  late String bankId;
  late String? detailBarangMasukId;
  late ProdukBarangMasukDrop? produk;
  late String? serialNumber;
  late String? kelengkapan;
  late int? qty;

  SubmitBarangMasukModel({
    required this.barangMasukId,
    required this.noDokument,
    required this.spId,
    required this.bankId,
    this.detailBarangMasukId,
    this.produk,
    this.serialNumber,
    this.kelengkapan,
    this.qty,
  });

  Map<String, dynamic> toJson() {
    return {
      "barang_masuk_id": barangMasukId,
      "sp_id": spId,
      "bank_id": bankId,
      "detail_barang_masuk_id": detailBarangMasukId,
      "no_dokument": noDokument,
      "produk_id": produk?.id,
      "sn": serialNumber,
      "kelengkapan": kelengkapan,
    };
  }
}
