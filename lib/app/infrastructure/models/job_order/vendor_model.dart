import '/path.dart';

class VendorModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;

  VendorModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory VendorModel.fromJson(Map<String, dynamic> json) {
    return VendorModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }
}

class VendorWithMeta {
  final Meta meta;
  final List<VendorModel> data;

  VendorWithMeta({required this.meta, required this.data});

  factory VendorWithMeta.fromJson(Map<String, dynamic> json) {
    return VendorWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<VendorModel>.from(json['data'].map((x) => VendorModel.fromJson(x))),
    );
  }
}
