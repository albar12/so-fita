import '/path.dart';

class BatchModel {
  final int id;
  final String noBatch;
  final String batch;
  final int vendorId;
  final int spId;
  final int startDate;
  final int endDate;

  BatchModel({
    required this.id,
    required this.noBatch,
    required this.batch,
    required this.vendorId,
    required this.spId,
    required this.startDate,
    required this.endDate,
  });

  factory BatchModel.fromJson(Map<String, dynamic> json) {
    return BatchModel(
      id: json['id'],
      noBatch: json['no_batch'],
      batch: json['batch'],
      vendorId: json['vendor_id'],
      spId: json['sp_id'],
      startDate: json['tgl_awal'],
      endDate: json['tgl_akhir'],
    );
  }
}

class BatchModelWithMeta {
  final Meta meta;
  final List<BatchModel> data;

  BatchModelWithMeta({required this.meta, required this.data});

  factory BatchModelWithMeta.fromJson(Map<String, dynamic> json) {
    return BatchModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<BatchModel>.from(json['data'].map((e) => BatchModel.fromJson(e))),
    );
  }
}
