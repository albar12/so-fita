import '/path.dart';

class EdcCheckStandardModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  EdcCheckStandardModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory EdcCheckStandardModel.fromJson(Map<String, dynamic> json) {
    return EdcCheckStandardModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class EdcCheckStandardWithMeta {
  final Meta meta;
  final List<EdcCheckStandardModel> data;
  EdcCheckStandardWithMeta({required this.meta, required this.data});

  factory EdcCheckStandardWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcCheckStandardWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => EdcCheckStandardModel.fromJson(x))),
    );
  }
}
