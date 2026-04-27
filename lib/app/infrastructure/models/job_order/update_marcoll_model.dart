import '/path.dart';

class UpdateMarcollModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  UpdateMarcollModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory UpdateMarcollModel.fromJson(Map<String, dynamic> json) {
    return UpdateMarcollModel(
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

class UpdateMarcollWithMeta {
  final Meta meta;
  final List<UpdateMarcollModel> data;

  UpdateMarcollWithMeta({required this.meta, required this.data});

  factory UpdateMarcollWithMeta.fromJson(Map<String, dynamic> json) {
    return UpdateMarcollWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<UpdateMarcollModel>.from(json['data'].map((x) => UpdateMarcollModel.fromJson(x))),
    );
  }
}
