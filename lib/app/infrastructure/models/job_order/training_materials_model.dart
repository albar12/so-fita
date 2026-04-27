import '/path.dart';

class TrainingMaterialsModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  TrainingMaterialsModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory TrainingMaterialsModel.fromJson(Map<String, dynamic> json) {
    return TrainingMaterialsModel(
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

class TrainingMaterialsWithMeta {
  final Meta meta;
  final List<TrainingMaterialsModel> data;
  TrainingMaterialsWithMeta({required this.meta, required this.data});

  factory TrainingMaterialsWithMeta.fromJson(Map<String, dynamic> json) {
    return TrainingMaterialsWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => TrainingMaterialsModel.fromJson(x))),
    );
  }
}
