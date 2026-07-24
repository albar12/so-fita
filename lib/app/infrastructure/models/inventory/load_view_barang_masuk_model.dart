import '/path.dart';

class LoadViewBarangMasukModel {
  final int detailBarangMasukId;
  final String kategori;
  final int produkId;
  final String produk;
  final int qty;
  final int? qtyInput;

  LoadViewBarangMasukModel({
    required this.detailBarangMasukId,
    required this.kategori,
    required this.produkId,
    required this.produk,
    required this.qty,
    this.qtyInput,
  });

  factory LoadViewBarangMasukModel.fromJson(Map<String, dynamic> json) {
    return LoadViewBarangMasukModel(
      detailBarangMasukId: json['detail_barang_masuk_id'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      qty: json['qty'],
      qtyInput: json['qty_input'],
    );
  }
}

class LoadViewBarangMasukModelWithMeta {
  final Meta meta;
  final List<LoadViewBarangMasukModel> data;

  LoadViewBarangMasukModelWithMeta({required this.meta, required this.data});

  factory LoadViewBarangMasukModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewBarangMasukModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewBarangMasukModel>.from(
        json['data'].map((e) => LoadViewBarangMasukModel.fromJson(e)),
      ),
    );
  }
}
