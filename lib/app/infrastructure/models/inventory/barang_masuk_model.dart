import '/path.dart';

class BarangMasukModel {
  final int id;
  final String noDokument;
  final String tglTerima;
  final String jamTerima;
  final String diserahkan;
  final String vendor;
  final String servicePoint;
  final String status;

  BarangMasukModel({
    required this.id,
    required this.noDokument,
    required this.tglTerima,
    required this.jamTerima,
    required this.diserahkan,
    required this.vendor,
    required this.servicePoint,
    required this.status,
  });

  factory BarangMasukModel.fromJson(Map<String, dynamic> json) {
    return BarangMasukModel(
      id: json['id'],
      noDokument: json['no_dokument'],
      tglTerima: json['tgl_terima'],
      jamTerima: json['jam_terima'],
      diserahkan: json['diserahkan'],
      vendor: json['vendor'],
      servicePoint: json['service_point'],
      status: json['status'],
    );
  }
}

class BarangMasukModelWithMeta {
  final Meta meta;
  final List<BarangMasukModel> data;

  BarangMasukModelWithMeta({required this.meta, required this.data});

  factory BarangMasukModelWithMeta.fromJson(Map<String, dynamic> json) {
    return BarangMasukModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<BarangMasukModel>.from(json['data'].map((e) => BarangMasukModel.fromJson(e))),
    );
  }
}
