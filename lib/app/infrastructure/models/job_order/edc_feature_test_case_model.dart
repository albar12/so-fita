import '/path.dart';

class EdcFeatureTestCaseModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  EdcFeatureTestCaseModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory EdcFeatureTestCaseModel.fromJson(Map<String, dynamic> json) {
    return EdcFeatureTestCaseModel(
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

class EdcFeatureTestCaseWithMeta {
  final Meta meta;
  final List<EdcFeatureTestCaseModel> data;
  EdcFeatureTestCaseWithMeta({required this.meta, required this.data});

  factory EdcFeatureTestCaseWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcFeatureTestCaseWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => EdcFeatureTestCaseModel.fromJson(x))),
    );
  }
}
