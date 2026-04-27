import '/path.dart';

class ReturTypeModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;

  ReturTypeModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory ReturTypeModel.fromJson(Map<String, dynamic> json) {
    return ReturTypeModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  static ReturTypeModel toEmpty() {
    return ReturTypeModel(id: 0, name: '', version: 0, isDelete: false);
  }
}

class ReturTypeWithMeta {
  final Meta meta;
  final List<ReturTypeModel> data;

  ReturTypeWithMeta({required this.meta, required this.data});

  factory ReturTypeWithMeta.fromJson(Map<String, dynamic> json) {
    return ReturTypeWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<ReturTypeModel>.from(json['data'].map((x) => ReturTypeModel.fromJson(x))),
    );
  }
}
