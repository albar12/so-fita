import '/path.dart';

class OtoritasModel {
  final int id;
  final int vendorId;
  final String name;
  final int version;

  OtoritasModel({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.version,
  });

  factory OtoritasModel.fromJson(Map<String, dynamic> json) {
    return OtoritasModel(
      id: json['id'],
      vendorId: json['vendor_id'],
      name: json['name'],
      version: json['version'],
    );
  }

  static OtoritasModel toEmpty() {
    return OtoritasModel(id: 0, vendorId: 0, name: "", version: 0);
  }
}

class OtoritasWithMeta {
  final Meta meta;
  final List<OtoritasModel> data;
  final List<dynamic> deleteId;

  OtoritasWithMeta({required this.meta, required this.data, required this.deleteId});

  factory OtoritasWithMeta.fromJson(Map<String, dynamic> json) {
    return OtoritasWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => OtoritasModel.fromJson(x))),
      deleteId: json['delete'],
    );
  }
}
