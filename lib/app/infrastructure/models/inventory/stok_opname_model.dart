import '/path.dart';

class StokOpnameModel {
  final int idBatch;
  late ProductModel? product;
  late String? serialNumber;
  late String? qty;
  late List<StokOpnameImagesModel>? imagePath;

  StokOpnameModel({
    required this.idBatch,
    this.product,
    this.serialNumber,
    this.qty,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      "id_batch": idBatch,
      "produk": product?.toJson(),
      "serial_number": serialNumber,
      "qty": qty,
    };
  }
}

class StokOpnameImagesModel {
  final String id;
  final String file;
  final int idBatch;

  StokOpnameImagesModel({required this.id, required this.file, required this.idBatch});
}
