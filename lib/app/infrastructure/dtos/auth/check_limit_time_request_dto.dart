class CheckLimitTimeRequestDto {
  final String serialNumber;
  final String productCode;
  final String deviceId;

  CheckLimitTimeRequestDto({
    required this.serialNumber,
    required this.productCode,
    required this.deviceId,
  });

  Map<String, dynamic> toJson() {
    return {
      'product_code': productCode,
      'serial_number': serialNumber,
      'device_id': deviceId,
    };
  }
}
