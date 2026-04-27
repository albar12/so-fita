class ReturRequestModel {
  final int idRetur;
  final int produkId;
  final String? serialNumber;

  ReturRequestModel({required this.idRetur, required this.produkId, this.serialNumber});

  factory ReturRequestModel.fromJson(Map<String, dynamic> json) {
    return ReturRequestModel(
      idRetur: json['id_retur'],
      produkId: json['produk_id'],
      serialNumber: json['serial_number'],
    );
  }
}
