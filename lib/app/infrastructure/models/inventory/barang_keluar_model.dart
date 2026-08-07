import '/path.dart';

class BarangKeluarModel {
  final int id;
  final String noDokument;
  final String tglKeluar;
  final String jamKeluar;
  final String vendor;
  final String servicePoint;
  final String keterangan;
  final String status;

  BarangKeluarModel({
    required this.id,
    required this.noDokument,
    required this.tglKeluar,
    required this.jamKeluar,
    required this.vendor,
    required this.servicePoint,
    required this.keterangan,
    required this.status,
  });

  factory BarangKeluarModel.fromJson(Map<String, dynamic> json) {
    return BarangKeluarModel(
      id: json['id'],
      noDokument: json['no_dokument'],
      tglKeluar: json['tgl_keluar'],
      jamKeluar: json['jam_keluar'],
      vendor: json['vendor'],
      servicePoint: json['service_point'],
      keterangan: json['keterangan'],
      status: json['status'],
    );
  }
}

class BarangKeluarModelWithMeta {
  final Meta meta;
  final List<BarangKeluarModel> data;

  BarangKeluarModelWithMeta({required this.meta, required this.data});

  factory BarangKeluarModelWithMeta.fromJson(Map<String, dynamic> json) {
    return BarangKeluarModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<BarangKeluarModel>.from(json['data'].map((e) => BarangKeluarModel.fromJson(e))),
    );
  }
}
