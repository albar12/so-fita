import '/path.dart';

class LoadViewSnBarangKeluarModel {
  final int detailBarangKeluarId;
  final int snBarangKeluarId;
  final String sn;
  final String kategori;
  final int produkId;
  final String produk;
  final String? kelengkapan;

  LoadViewSnBarangKeluarModel({
    required this.detailBarangKeluarId,
    required this.snBarangKeluarId,
    required this.sn,
    required this.kategori,
    required this.produkId,
    required this.produk,
    this.kelengkapan,
  });

  factory LoadViewSnBarangKeluarModel.fromJson(Map<String, dynamic> json) {
    return LoadViewSnBarangKeluarModel(
      detailBarangKeluarId: json['detail_barang_keluar_id'],
      snBarangKeluarId: json['sn_barang_keluar_id'],
      sn: json['sn'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      kelengkapan: json['kelengkapan'],
    );
  }
}

class LoadViewSnBarangKeluarModelWithMeta {
  final Meta meta;
  final List<LoadViewSnBarangKeluarModel> data;

  LoadViewSnBarangKeluarModelWithMeta({required this.meta, required this.data});

  factory LoadViewSnBarangKeluarModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewSnBarangKeluarModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewSnBarangKeluarModel>.from(
        json['data'].map((e) => LoadViewSnBarangKeluarModel.fromJson(e)),
      ),
    );
  }
}
