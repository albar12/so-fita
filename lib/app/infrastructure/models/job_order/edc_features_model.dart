import '/path.dart';

class EdcFeaturesModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final int bankId;
  final bool isDelete;
  bool value;

  EdcFeaturesModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.bankId,
    required this.isDelete,
    this.value = false,
  });

  factory EdcFeaturesModel.fromJson(Map<String, dynamic> json) {
    return EdcFeaturesModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      bankId: json['id_bank'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class EdcFeaturesWithMeta {
  final Meta meta;
  final List<EdcFeaturesModel> data;
  EdcFeaturesWithMeta({required this.meta, required this.data});

  factory EdcFeaturesWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcFeaturesWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => EdcFeaturesModel.fromJson(x))),
    );
  }
}
