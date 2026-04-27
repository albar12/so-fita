import '/path.dart';

class ComLineModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  ComLineModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory ComLineModel.fromJson(Map<String, dynamic> json) {
    return ComLineModel(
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

class ComLineWithMeta {
  final Meta meta;
  final List<ComLineModel> data;

  ComLineWithMeta({required this.meta, required this.data});

  factory ComLineWithMeta.fromJson(Map<String, dynamic> json) {
    return ComLineWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<ComLineModel>.from(json['data'].map((x) => ComLineModel.fromJson(x))),
    );
  }
}
