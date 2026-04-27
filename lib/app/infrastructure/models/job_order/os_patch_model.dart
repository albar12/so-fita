import '/path.dart';

class OsPatchModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  OsPatchModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory OsPatchModel.fromJson(Map<String, dynamic> json) {
    return OsPatchModel(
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

class OsPatchWithMeta {
  final Meta meta;
  final List<OsPatchModel> data;

  OsPatchWithMeta({required this.meta, required this.data});

  factory OsPatchWithMeta.fromJson(Map<String, dynamic> json) {
    return OsPatchWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<OsPatchModel>.from(json['data'].map((x) => OsPatchModel.fromJson(x))),
    );
  }
}
