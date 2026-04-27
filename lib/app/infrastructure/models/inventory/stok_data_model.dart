import 'package:uuid/uuid.dart';

import '/path.dart';

class StokDataModel {
  final String? id;
  final String? noDocument;
  final String? servicePoint;
  final String? vendorId;
  final String? bankId;
  final String? teknisi;
  final int? dateOut;
  final int? timeOut;
  final String? information;
  final String productId;
  final String? equipmentsId;
  final String? categoryId;
  final int? stok;
  late int qty;
  final String? serialNumber;
  final String? productInformation;
  late int? idRetur;
  late int? idTransfer;
  late bool? isApproved;
  late bool? isApprovedTransfer;

  StokDataModel({
    this.id,
    this.noDocument,
    this.servicePoint,
    this.vendorId,
    this.bankId,
    this.teknisi,
    this.dateOut,
    this.timeOut,
    this.information,
    required this.productId,
    this.equipmentsId,
    this.categoryId,
    this.stok,
    required this.qty,
    this.serialNumber,
    this.productInformation,
    this.idRetur,
    this.idTransfer,
    this.isApproved,
    this.isApprovedTransfer,
  });

  factory StokDataModel.fromJson(Map<String, dynamic> json) {
    return StokDataModel(
      id: Uuid().v4(),
      noDocument: json['no_dokument'],
      servicePoint: json['sp_id'],
      vendorId: json['vendor_id'],
      bankId: json['bank_id'],
      teknisi: json['teknisi'],
      dateOut: json['date_out'],
      timeOut: json['time_out'],
      information: json['information'],
      productId: json['produk_id'],
      equipmentsId: json['id_kelengkapan_bukan_id_produk'],
      categoryId: json['category_id'],
      stok: json['stok'],
      qty: json['qty'],
      serialNumber: json['serial_number'],
      productInformation: json['product_information'],
      idRetur: json['id_retur'] != null ? int.parse(json['id_retur']) : null,
      idTransfer: json['id_transfer'] != null ? int.parse(json['id_transfer']) : null,
    );
  }

  static StokDataModel toEmpty() {
    return StokDataModel(
      id: "",
      noDocument: "",
      servicePoint: "",
      vendorId: "",
      bankId: "",
      teknisi: "",
      dateOut: 0,
      timeOut: 0,
      information: '',
      productId: '',
      equipmentsId: "",
      categoryId: '',
      stok: 0,
      qty: 0,
      serialNumber: '',
      productInformation: '',
      idRetur: null,
      idTransfer: null,
    );
  }
}

class StokDataWithMeta {
  final Meta meta;
  final List<StokDataModel> data;

  StokDataWithMeta({required this.meta, required this.data});

  factory StokDataWithMeta.fromJson(Map<String, dynamic> json) {
    return StokDataWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<StokDataModel>.from(json['data'].map((x) => StokDataModel.fromJson(x))),
    );
  }
}
