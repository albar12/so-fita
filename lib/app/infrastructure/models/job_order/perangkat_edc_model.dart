import '/path.dart';

class PerangkatEdcModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  late String? value;

  PerangkatEdcModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value,
  });

  factory PerangkatEdcModel.fromJson(Map<String, dynamic> json) {
    return PerangkatEdcModel(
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

class PerangkatEdcWithMeta {
  final Meta meta;
  final List<PerangkatEdcModel> data;

  PerangkatEdcWithMeta({required this.meta, required this.data});

  factory PerangkatEdcWithMeta.fromJson(Map<String, dynamic> json) {
    return PerangkatEdcWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<PerangkatEdcModel>.from(json['data'].map((x) => PerangkatEdcModel.fromJson(x))),
    );
  }
}
