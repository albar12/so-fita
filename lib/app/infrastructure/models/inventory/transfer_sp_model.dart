import '/path.dart';

class TransferSpModel {
  final int id;
  final String noDokument;
  final String tglTransfer;
  final String jamTransfer;
  final String vendor;
  final String servicePoint;
  final String? keterangan;
  final String status;

  TransferSpModel({
    required this.id,
    required this.noDokument,
    required this.tglTransfer,
    required this.jamTransfer,
    required this.vendor,
    required this.servicePoint,
    this.keterangan,
    required this.status,
  });

  factory TransferSpModel.fromJson(Map<String, dynamic> json) {
    return TransferSpModel(
      id: json['id'],
      noDokument: json['no_dokument'],
      tglTransfer: json['tgl_transfer'],
      jamTransfer: json['jam_transfer'],
      vendor: json['vendor'],
      servicePoint: json['service_point'],
      keterangan: json['keterangan'],
      status: json['status'],
    );
  }
}

class TransferSpModelWithMeta {
  final Meta meta;
  final List<TransferSpModel> data;

  TransferSpModelWithMeta({required this.meta, required this.data});

  factory TransferSpModelWithMeta.fromJson(Map<String, dynamic> json) {
    return TransferSpModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<TransferSpModel>.from(json['data'].map((e) => TransferSpModel.fromJson(e))),
    );
  }
}
