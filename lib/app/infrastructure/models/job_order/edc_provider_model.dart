import '/path.dart';

class EdcProviderModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  EdcProviderModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory EdcProviderModel.fromJson(Map<String, dynamic> json) {
    return EdcProviderModel(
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

class EdcProviderWithMeta {
  final Meta meta;
  final List<EdcProviderModel> data;

  EdcProviderWithMeta({required this.meta, required this.data});

  factory EdcProviderWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcProviderWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<EdcProviderModel>.from(json['data'].map((x) => EdcProviderModel.fromJson(x))),
    );
  }
}
