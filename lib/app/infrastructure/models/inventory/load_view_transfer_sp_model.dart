import '/path.dart';

class LoadViewTransferSpModel {
  final int detailTransferId;
  final String kategori;
  final int produkId;
  final String produk;
  final int qty;
  final int? qtyInput;
  final int? qtyTerima;

  LoadViewTransferSpModel({
    required this.detailTransferId,
    required this.kategori,
    required this.produkId,
    required this.produk,
    required this.qty,
    this.qtyInput,
    this.qtyTerima,
  });

  factory LoadViewTransferSpModel.fromJson(Map<String, dynamic> json) {
    return LoadViewTransferSpModel(
      detailTransferId: json['detail_transfer_id'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      qty: json['qty'],
      qtyInput: json['qty_input'],
      qtyTerima: json['qty_terima'],
    );
  }
}

class LoadViewTransferSpModelWithMeta {
  final Meta meta;
  final List<LoadViewTransferSpModel> data;

  LoadViewTransferSpModelWithMeta({required this.meta, required this.data});

  factory LoadViewTransferSpModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewTransferSpModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewTransferSpModel>.from(
        json['data'].map((e) => LoadViewTransferSpModel.fromJson(e)),
      ),
    );
  }
}
