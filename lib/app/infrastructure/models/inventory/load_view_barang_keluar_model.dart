import '/path.dart';

class LoadViewBarangKeluarModel {
  final int detailBarangKeluarId;
  final String kategori;
  final int produkId;
  final String produk;
  final int qty;
  final int? qtyInput;

  LoadViewBarangKeluarModel({
    required this.detailBarangKeluarId,
    required this.kategori,
    required this.produkId,
    required this.produk,
    required this.qty,
    this.qtyInput,
  });

  factory LoadViewBarangKeluarModel.fromJson(Map<String, dynamic> json) {
    return LoadViewBarangKeluarModel(
      detailBarangKeluarId: json['detail_barang_keluar_id'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      qty: json['qty'],
      qtyInput: json['qty_input'],
    );
  }
}

class LoadViewBarangKeluarModelWithMeta {
  final Meta meta;
  final List<LoadViewBarangKeluarModel> data;

  LoadViewBarangKeluarModelWithMeta({required this.meta, required this.data});

  factory LoadViewBarangKeluarModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewBarangKeluarModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewBarangKeluarModel>.from(
        json['data'].map((e) => LoadViewBarangKeluarModel.fromJson(e)),
      ),
    );
  }
}
