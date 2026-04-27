import '/path.dart';

class UpdateEosModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  UpdateEosModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory UpdateEosModel.fromJson(Map<String, dynamic> json) {
    return UpdateEosModel(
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

class UpdateEosWithMeta {
  final Meta meta;
  final List<UpdateEosModel> data;

  UpdateEosWithMeta({required this.meta, required this.data});

  factory UpdateEosWithMeta.fromJson(Map<String, dynamic> json) {
    return UpdateEosWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<UpdateEosModel>.from(json['data'].map((x) => UpdateEosModel.fromJson(x))),
    );
  }
}
