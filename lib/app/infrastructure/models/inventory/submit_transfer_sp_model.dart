import '/path.dart';

class SubmitTransferSpModel {
  late String transferId;
  late String noDokument;
  late String spId;
  late String bankId;
  late String? detailTransferId;
  late ProdukTransferSpDrop? produk;
  late String? serialNumber;
  late String? kelengkapan;
  late int? qty;
  late String? status;

  SubmitTransferSpModel({
    required this.transferId,
    required this.noDokument,
    required this.spId,
    required this.bankId,
    this.detailTransferId,
    this.produk,
    this.serialNumber,
    this.kelengkapan,
    this.qty,
    this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      "transfer_id": transferId,
      "sp_id": spId,
      "bank_id": bankId,
      "detail_transfer_id": detailTransferId,
      "no_dokument": noDokument,
      "produk_id": produk?.id,
      "sn": serialNumber,
      "kelengkapan": kelengkapan,
      "status": status,
    };
  }
}
