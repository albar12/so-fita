import '/path.dart';

class ReplaceItemModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;
  ReplaceItemModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory ReplaceItemModel.fromJson(Map<String, dynamic> json) {
    return ReplaceItemModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  static ReplaceItemModel toEmpty() {
    return ReplaceItemModel(id: 0, name: "", version: 0, isDelete: false);
  }
}

class ReplaceItemWithMeta {
  final Meta meta;
  final List<ReplaceItemModel> data;

  ReplaceItemWithMeta({required this.meta, required this.data});

  factory ReplaceItemWithMeta.fromJson(Map<String, dynamic> json) {
    return ReplaceItemWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((e) => ReplaceItemModel.fromJson(e))),
    );
  }
}
