import '/path.dart';

class CategoryJobModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;

  CategoryJobModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory CategoryJobModel.fromJson(Map<String, dynamic> json) {
    return CategoryJobModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class CategoryJobWithMeta {
  final Meta meta;
  final List<CategoryJobModel> data;

  CategoryJobWithMeta({required this.meta, required this.data});

  factory CategoryJobWithMeta.fromJson(Map<String, dynamic> json) {
    return CategoryJobWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CategoryJobModel>.from(json['data'].map((x) => CategoryJobModel.fromJson(x))),
    );
  }
}
