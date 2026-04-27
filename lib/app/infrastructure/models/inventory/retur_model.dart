import 'dart:typed_data';
import 'package:uuid/uuid.dart';

import '/path.dart';

class ReturModel {
  late String? id;
  late int? idJob;
  late String? serialNumber;
  late String? merchantName;
  late String? picName;
  late String? telpPic;
  late int? productId;
  late int? categoryId;
  late int? itemStatusId;
  late String? machineEquipments;
  late int? jobId;
  late int? spId;
  late int? vendorId;
  late int? bankId;
  late Uint8List? signature;
  late int? idTarikan;
  late bool? isApproved;
  late int? idRetur;
  late bool? isApprovedRetur;
  late int? qty;
  late int? approveCount;
  late int? approveCountRetur;

  ReturModel({
    this.id,
    this.idJob,
    this.serialNumber,
    this.merchantName,
    this.picName,
    this.telpPic,
    this.productId,
    this.categoryId,
    this.itemStatusId,
    this.machineEquipments,
    this.jobId,
    this.spId,
    this.vendorId,
    this.bankId,
    this.signature,
    this.idTarikan,
    this.isApproved,
    this.idRetur,
    this.isApprovedRetur,
    this.qty,
    this.approveCount,
    this.approveCountRetur,
  });

  factory ReturModel.fromJson(Map<String, dynamic> json) {
    return ReturModel(
      id: Uuid().v4(),
      idJob: json['job_id'],
      serialNumber: json['serial_number'],
      merchantName: json['merchant_name'],
      picName: json['pic_name'],
      telpPic: json['telp_pic'],
      productId: json['product_id'],
      categoryId: json['category_id'],
      itemStatusId: json['item_status_id'],
      machineEquipments: json['machine_equipments'],
      jobId: json['job_id'],
      spId: json['sp_id'],
      vendorId: json['vendor_id'],
      bankId: json['bank_id'],
      idTarikan: json['id_tarikan'],
      isApproved: json['is_approved'],
      idRetur: json['id_retur'],
      isApprovedRetur: json['is_approved_retur'],
      qty: json['qty'],
      approveCount: json['approve_count'],
      approveCountRetur: json['approve_count_retur'],
    );
  }

  static ReturModel toEmpty() {
    return ReturModel(
      id: null,
      idJob: null,
      serialNumber: null,
      merchantName: null,
      picName: null,
      telpPic: null,
      productId: null,
      itemStatusId: null,
      machineEquipments: null,
      jobId: null,
      spId: null,
      vendorId: null,
      bankId: null,
      signature: null,
      idTarikan: null,
      isApproved: null,
      idRetur: null,
      qty: null,
      isApprovedRetur: null,
      approveCountRetur: null,
    );
  }
}

class ReturWithMeta {
  final Meta meta;
  final List<ReturModel> data;

  ReturWithMeta({required this.meta, required this.data});

  factory ReturWithMeta.fromJson(Map<String, dynamic> json) {
    return ReturWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<ReturModel>.from(json['data'].map((x) => ReturModel.fromJson(x))),
    );
  }
}

class SerialNumberStokImagesModel {
  final String id;
  final String file;
  final String idRetur;

  SerialNumberStokImagesModel({required this.id, required this.file, required this.idRetur});
}

class MachineStokImagesModel {
  final String id;
  final String file;
  final String idRetur;

  MachineStokImagesModel({required this.id, required this.file, required this.idRetur});
}
