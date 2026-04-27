import '/path.dart';

class AppVersionModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  AppVersionModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory AppVersionModel.fromJson(Map<String, dynamic> json) {
    return AppVersionModel(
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

class AppVersionWithMeta {
  final Meta meta;
  final List<AppVersionModel> data;

  AppVersionWithMeta({required this.meta, required this.data});

  factory AppVersionWithMeta.fromJson(Map<String, dynamic> json) {
    return AppVersionWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<AppVersionModel>.from(json['data'].map((x) => AppVersionModel.fromJson(x))),
    );
  }
}
