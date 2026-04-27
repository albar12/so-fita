import 'dart:typed_data';

class ReturRequestDto {
  final String id;
  final String serialNumber;
  final String merchantName;
  final String picName;
  final String telpPic;
  final int productId;
  final int categoryId;
  final int itemStatusId;
  final String machineEquipments;
  final int? jobId;
  final int? spId;
  final int? vendorId;
  final int? bankId;
  final Uint8List signature;

  ReturRequestDto({
    required this.id,
    required this.serialNumber,
    required this.merchantName,
    required this.picName,
    required this.telpPic,
    required this.productId,
    required this.categoryId,
    required this.itemStatusId,
    required this.machineEquipments,
    this.jobId,
    this.spId,
    this.vendorId,
    this.bankId,
    required this.signature,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "serial_number": serialNumber,
      "merchant_name": merchantName,
      "pic_name": picName,
      "telp_pic": telpPic,
      "product_id": productId,
      "category_id": categoryId,
      "item_status_id": itemStatusId,
      "job_id": jobId,
      "sp_id": spId,
      "vendor_id": vendorId,
      "machine_equipments": machineEquipments,
      "bank_id": bankId,
    };
  }
}
