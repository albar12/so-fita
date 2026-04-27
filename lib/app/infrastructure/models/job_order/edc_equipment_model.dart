import '/path.dart';

class EdcEquipmentModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  int value;

  EdcEquipmentModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = 0,
  });

  factory EdcEquipmentModel.fromJson(Map<String, dynamic> json) {
    return EdcEquipmentModel(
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

class EdcEquipmentWithMeta {
  final Meta meta;
  final List<EdcEquipmentModel> data;
  EdcEquipmentWithMeta({required this.meta, required this.data});

  factory EdcEquipmentWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcEquipmentWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => EdcEquipmentModel.fromJson(x))),
    );
  }
}
