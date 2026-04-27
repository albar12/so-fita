import '/path.dart';

class CategoryStokModel {
  final int id;
  final String name;
  final int? parentId;
  final int version;
  final bool isDelete;

  CategoryStokModel({
    required this.id,
    required this.name,
    this.parentId,
    required this.version,
    required this.isDelete,
  });

  factory CategoryStokModel.fromJson(Map<String, dynamic> json) {
    return CategoryStokModel(
      id: json['id'],
      name: json['name'],
      parentId: json['parent_id'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }
  static CategoryStokModel toEmpty() {
    return CategoryStokModel(id: 0, name: "", parentId: null, version: 0, isDelete: false);
  }
}

class CategoryStokWithMeta {
  final Meta meta;
  final List<CategoryStokModel> data;

  CategoryStokWithMeta({required this.meta, required this.data});

  factory CategoryStokWithMeta.fromJson(Map<String, dynamic> json) {
    return CategoryStokWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<CategoryStokModel>.from(json['data'].map((e) => CategoryStokModel.fromJson(e))),
    );
  }
}
