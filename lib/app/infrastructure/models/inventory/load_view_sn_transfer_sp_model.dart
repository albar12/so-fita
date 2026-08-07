import '/path.dart';

class LoadViewSnTransferSpModel {
  final int detailTransferId;
  final int snTransferId;
  final String sn;
  final String kategori;
  final int produkId;
  final String produk;
  final String? kelengkapan;
  final String? kelengkapanTerima;

  LoadViewSnTransferSpModel({
    required this.detailTransferId,
    required this.snTransferId,
    required this.sn,
    required this.kategori,
    required this.produkId,
    required this.produk,
    this.kelengkapan,
    this.kelengkapanTerima,
  });

  factory LoadViewSnTransferSpModel.fromJson(Map<String, dynamic> json) {
    return LoadViewSnTransferSpModel(
      detailTransferId: json['detail_transfer_id'],
      snTransferId: json['sn_transfer_id'],
      sn: json['sn'],
      kategori: json['kategori'],
      produkId: json['produk_id'],
      produk: json['produk'],
      kelengkapan: json['kelengkapan'],
      kelengkapanTerima: json['kelengkapan_terima'],
    );
  }
}

class LoadViewSnTransferSpModelWithMeta {
  final Meta meta;
  final List<LoadViewSnTransferSpModel> data;

  LoadViewSnTransferSpModelWithMeta({required this.meta, required this.data});

  factory LoadViewSnTransferSpModelWithMeta.fromJson(Map<String, dynamic> json) {
    return LoadViewSnTransferSpModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<LoadViewSnTransferSpModel>.from(
        json['data'].map((e) => LoadViewSnTransferSpModel.fromJson(e)),
      ),
    );
  }
}
