import '/path.dart';

class OtoritasSpModel {
  final int id;
  final int spId;
  final String name;
  final int version;

  OtoritasSpModel({
    required this.id,
    required this.spId,
    required this.name,
    required this.version,
  });

  factory OtoritasSpModel.fromJson(Map<String, dynamic> json) {
    return OtoritasSpModel(
      id: json['id'],
      spId: json['sp_id'],
      name: json['name'],
      version: json['version'],
    );
  }

  static OtoritasSpModel toEmpty() {
    return OtoritasSpModel(id: 0, spId: 0, name: "", version: 0);
  }
}

class OtoritasSpWithMeta {
  final Meta meta;
  final List<OtoritasSpModel> data;
  final List<dynamic> deleteId;

  OtoritasSpWithMeta({required this.meta, required this.data, required this.deleteId});

  factory OtoritasSpWithMeta.fromJson(Map<String, dynamic> json) {
    return OtoritasSpWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => OtoritasSpModel.fromJson(x))),
      deleteId: json['delete'],
    );
  }
}
