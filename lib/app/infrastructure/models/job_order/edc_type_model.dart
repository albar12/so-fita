import '/path.dart';

class EdcTypeModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  EdcTypeModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory EdcTypeModel.fromJson(Map<String, dynamic> json) {
    return EdcTypeModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class EdcTypeWithMeta {
  final Meta meta;
  final List<EdcTypeModel> data;

  EdcTypeWithMeta({required this.meta, required this.data});

  factory EdcTypeWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcTypeWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<EdcTypeModel>.from(json['data'].map((x) => EdcTypeModel.fromJson(x))),
    );
  }
}
