import '/path.dart';

class CheckApproveReturModel {
  final String idRetur;
  final String produkId;
  final bool? isApproved;
  final String? serialNumber;
  final String? equipments;
  final String qty;

  CheckApproveReturModel({
    required this.idRetur,
    required this.produkId,
    this.isApproved,
    this.serialNumber,
    this.equipments,
    required this.qty,
  });

  factory CheckApproveReturModel.fromJson(Map<String, dynamic> json) {
    return CheckApproveReturModel(
      idRetur: json['id_retur'],
      produkId: json['produk_id'],
      isApproved: json['is_approved'],
      serialNumber: json['serial_number'],
      equipments: json['kelengkapan'],
      qty: json['qty'],
    );
  }
}

class CheckApproveReturWithMeta {
  final Meta meta;
  final List<CheckApproveReturModel> data;

  CheckApproveReturWithMeta({required this.meta, required this.data});

  factory CheckApproveReturWithMeta.fromJson(Map<String, dynamic> json) {
    return CheckApproveReturWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CheckApproveReturModel>.from(
        json['data'].map((e) => CheckApproveReturModel.fromJson(e)),
      ),
    );
  }
}
