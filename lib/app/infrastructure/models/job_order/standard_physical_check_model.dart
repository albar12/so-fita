import '/path.dart';

class StandardPhysicalCheckModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  StandardPhysicalCheckModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory StandardPhysicalCheckModel.fromJson(Map<String, dynamic> json) {
    return StandardPhysicalCheckModel(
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

class StandardPhysicalCheckWithMeta {
  final Meta meta;
  final List<StandardPhysicalCheckModel> data;
  StandardPhysicalCheckWithMeta({required this.meta, required this.data});

  factory StandardPhysicalCheckWithMeta.fromJson(Map<String, dynamic> json) {
    return StandardPhysicalCheckWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => StandardPhysicalCheckModel.fromJson(x))),
    );
  }
}
