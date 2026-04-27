class TarikanRequestModel {
  final int idTarikan;
  final int produkId;
  final String? serialNumber;

  TarikanRequestModel({required this.idTarikan, required this.produkId, this.serialNumber});

  factory TarikanRequestModel.fromJson(Map<String, dynamic> json) {
    return TarikanRequestModel(
      idTarikan: json['id_tarikan'],
      produkId: json['produk_id'],
      serialNumber: json['serial_number'],
    );
  }
}
