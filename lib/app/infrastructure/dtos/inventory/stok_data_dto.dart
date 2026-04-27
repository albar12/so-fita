class StokDataSnDto {
  final String serialNumber;
  final int produkId;
  final String snType;
  final int qty;

  StokDataSnDto({
    required this.serialNumber,
    required this.produkId,
    this.snType = "Ya",
    this.qty = 1,
  });
}

class StokDataNonSnDto {
  final int produkId;
  final String snType;
  final int qty;
  final String equipment;

  StokDataNonSnDto({
    required this.produkId,
    this.snType = "Tidak",
    required this.qty,
    this.equipment = 'Tidak',
  });
}
