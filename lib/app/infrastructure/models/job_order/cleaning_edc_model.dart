import '/path.dart';

class CleaningEdcModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  CleaningEdcModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory CleaningEdcModel.fromJson(Map<String, dynamic> json) {
    return CleaningEdcModel(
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

class CleaningEdcWithMeta {
  final Meta meta;
  final List<CleaningEdcModel> data;

  CleaningEdcWithMeta({required this.meta, required this.data});

  factory CleaningEdcWithMeta.fromJson(Map<String, dynamic> json) {
    return CleaningEdcWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CleaningEdcModel>.from(json['data'].map((x) => CleaningEdcModel.fromJson(x))),
    );
  }
}
