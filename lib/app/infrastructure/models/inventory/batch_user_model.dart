import '/path.dart';

class BatchUserModel {
  final int id;
  final String noBatch;
  final String batch;
  final int vendorId;
  final int spId;
  final int startDate;
  final int endDate;
  final List<ProductModel> product;
  final bool imageMandatory;

  BatchUserModel({
    required this.id,
    required this.noBatch,
    required this.batch,
    required this.vendorId,
    required this.spId,
    required this.startDate,
    required this.endDate,
    required this.product,
    required this.imageMandatory,
  });

  factory BatchUserModel.fromJson(Map<String, dynamic> json) {
    return BatchUserModel(
      id: json['id'],
      noBatch: json['no_batch'],
      batch: json['batch'],
      vendorId: json['vendor_id'],
      spId: json['sp_id'],
      startDate: json['tgl_awal'],
      endDate: json['tgl_akhir'],
      product: List<ProductModel>.from(json['produk'].map((e) => ProductModel.fromJson(e))),
      imageMandatory: json['image_mandatory'],
    );
  }
}
