import '/path.dart';

class TeknisiModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;

  TeknisiModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory TeknisiModel.fromJson(Map<String, dynamic> json) {
    return TeknisiModel(
      id: json['id'],
      name: json['username'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }

  static TeknisiModel toEmpty() {
    return TeknisiModel(id: 0, name: '', version: 0, isDelete: false);
  }
}

class TeknisiWithMeta {
  final Meta meta;
  final List<TeknisiModel> data;

  TeknisiWithMeta({required this.meta, required this.data});

  factory TeknisiWithMeta.fromJson(Map<String, dynamic> json) {
    return TeknisiWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<TeknisiModel>.from(json['data'].map((x) => TeknisiModel.fromJson(x))),
    );
  }
}
