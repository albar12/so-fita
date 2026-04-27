import '/path.dart';

class ItemStatusModel {
  final int id;
  final String name;
  final int version;

  final bool isDelete;
  int value;

  ItemStatusModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
    this.value = 0,
  });

  factory ItemStatusModel.fromJson(Map<String, dynamic> json) {
    return ItemStatusModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  static ItemStatusModel toEmpty() {
    return ItemStatusModel(id: 0, name: '', version: 0, value: 0, isDelete: false);
  }
}

class ItemStatusWithMeta {
  final Meta meta;
  final List<ItemStatusModel> data;

  ItemStatusWithMeta({required this.meta, required this.data});

  factory ItemStatusWithMeta.fromJson(Map<String, dynamic> json) {
    return ItemStatusWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((e) => ItemStatusModel.fromJson(e))),
    );
  }
}
