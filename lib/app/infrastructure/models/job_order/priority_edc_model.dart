import '/path.dart';

class PriorityEdcModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  PriorityEdcModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory PriorityEdcModel.fromJson(Map<String, dynamic> json) {
    return PriorityEdcModel(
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

class PriorityEdcWithMeta {
  final Meta meta;
  final List<PriorityEdcModel> data;

  PriorityEdcWithMeta({required this.meta, required this.data});

  factory PriorityEdcWithMeta.fromJson(Map<String, dynamic> json) {
    return PriorityEdcWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<PriorityEdcModel>.from(json['data'].map((x) => PriorityEdcModel.fromJson(x))),
    );
  }
}
