class ActivationRequestDto {
  final String tryoutCategory;
  final String serialNumber;
  final String kodeProduk;
  final String deviceID;
  final String name;

  ActivationRequestDto({
    required this.tryoutCategory,
    required this.serialNumber,
    required this.kodeProduk,
    required this.deviceID,
    required this.name,
  });

  // to Json
  Map<String, dynamic> toJson() {
    return {
      'tryout_category': tryoutCategory,
      'serial_number': serialNumber,
      'kode_produk': kodeProduk,
      'device_id': deviceID,
      'name': name,
    };
  }
}
