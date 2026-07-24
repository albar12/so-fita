import '/path.dart';

class LoadViewSnBarangMasukModel {
  final int detailBarangMasukId;
  final int snId;
  final String sn;
  final String kategori;
  final int produkId;
  final String produk;
  final String? kelengkapan;

  LoadViewSnBarangMasukModel({
    required this.detailBarangMasukId,
    required this.snId,
    required this.sn,
    required this.kategori,
    required this.produkId,
    required this.produk,
    this.kelengkapan,
  });

  factory LoadViewSnBarangMasukModel.fromJson(Map<String, dynamic> json) {
    return LoadViewSnBarangMasukModel(
      detailBarangMasukId: json['detail_barang_masuk_id'],
      snId: json['sn_id'],
      sn: json['sn'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      kelengkapan: json['kelengkapan'],
    );
  }
}

class LoadViewSnBarangMasukModelWithMeta {
  final Meta meta;
  final List<LoadViewSnBarangMasukModel> data;

  LoadViewSnBarangMasukModelWithMeta({required this.meta, required this.data});

  factory LoadViewSnBarangMasukModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewSnBarangMasukModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewSnBarangMasukModel>.from(
        json['data'].map((e) => LoadViewSnBarangMasukModel.fromJson(e)),
      ),
    );
  }
}
