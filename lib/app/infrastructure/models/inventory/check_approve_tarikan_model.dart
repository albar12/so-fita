import '/path.dart';

class CheckApproveTarikanModel {
  final String idTarikan;
  final int produkId;
  final bool? isApproved;
  final String? serialNumber;

  CheckApproveTarikanModel({
    required this.idTarikan,
    required this.produkId,
    this.isApproved,
    this.serialNumber,
  });

  factory CheckApproveTarikanModel.fromJson(Map<String, dynamic> json) {
    return CheckApproveTarikanModel(
      idTarikan: json['id_tarikan'],
      produkId: int.parse(json['produk_id']),
      isApproved: json['is_approved'],
      serialNumber: json['serial_number'],
    );
  }
}

class CheckApproveTarikanWithMeta {
  final Meta meta;
  final List<CheckApproveTarikanModel> data;

  CheckApproveTarikanWithMeta({required this.meta, required this.data});

  factory CheckApproveTarikanWithMeta.fromJson(Map<String, dynamic> json) {
    return CheckApproveTarikanWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CheckApproveTarikanModel>.from(
        json['data'].map((e) => CheckApproveTarikanModel.fromJson(e)),
      ),
    );
  }
}
