import '/path.dart';

class EnvModel {
  final int id;
  final String key;
  final String value;
  final int version;
  final bool isDelete;

  EnvModel({
    required this.id,
    required this.key,
    required this.version,
    required this.value,
    required this.isDelete,
  });

  factory EnvModel.fromJson(Map<String, dynamic> json) {
    return EnvModel(
      id: json['id'],
      key: json['key'],
      value: json['value'],
      // version: json['version'],
      version: 0,
      isDelete: json['is_delete'],
    );
  }
}

class EnvWithMeta {
  final Meta meta;
  final List<EnvModel> data;

  EnvWithMeta({required this.meta, required this.data});

  factory EnvWithMeta.fromJson(Map<String, dynamic> json) {
    return EnvWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<EnvModel>.from(json['data'].map((x) => EnvModel.fromJson(x))),
    );
  }
}
