import '/path.dart';

class StatusJobModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final String statusMobile;
  final bool isDelete;

  StatusJobModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.statusMobile,
    required this.isDelete,
  });

  factory StatusJobModel.fromJson(Map<String, dynamic> json) {
    return StatusJobModel(
      id: json['id'],
      name: json['nama'],
      version: json['version'],
      vendorId: json['vendor_id'],
      statusMobile: json['status_mobile'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class StatusJobWithMeta {
  final Meta meta;
  final List<StatusJobModel> data;

  StatusJobWithMeta({required this.meta, required this.data});

  factory StatusJobWithMeta.fromJson(Map<String, dynamic> json) {
    return StatusJobWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<StatusJobModel>.from(json['data'].map((x) => StatusJobModel.fromJson(x))),
    );
  }
}
