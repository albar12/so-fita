import '/path.dart';

class ServicePointModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  ServicePointModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory ServicePointModel.fromJson(Map<String, dynamic> json) {
    return ServicePointModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }
}

class ServicePointWithMeta {
  final Meta meta;
  final List<ServicePointModel> data;

  ServicePointWithMeta({required this.meta, required this.data});

  factory ServicePointWithMeta.fromJson(Map<String, dynamic> json) {
    return ServicePointWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<ServicePointModel>.from(json['data'].map((x) => ServicePointModel.fromJson(x))),
    );
  }
}
