import '/path.dart';

class CheckApproveTransferModel {
  final String idTransfer;
  final int produkId;
  final bool? isApproved;
  final String? serialNumber;
  final int? qty;

  CheckApproveTransferModel({
    required this.idTransfer,
    required this.produkId,
    this.isApproved,
    this.serialNumber,
    this.qty,
  });

  factory CheckApproveTransferModel.fromJson(Map<String, dynamic> json) {
    return CheckApproveTransferModel(
      idTransfer: json['id_transfer'],
      produkId: int.parse(json['produk_id']),
      isApproved: json['is_approved'],
      serialNumber: json['serial_number'],
      qty: json['qty'],
    );
  }
}

class CheckApproveTransferWithMeta {
  final Meta meta;
  final List<CheckApproveTransferModel> data;

  CheckApproveTransferWithMeta({required this.meta, required this.data});

  factory CheckApproveTransferWithMeta.fromJson(Map<String, dynamic> json) {
    return CheckApproveTransferWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CheckApproveTransferModel>.from(
        json['data'].map((e) => CheckApproveTransferModel.fromJson(e)),
      ),
    );
  }
}
