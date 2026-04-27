import '/path.dart';

class CheckVersionModel {
  final String key;
  final int value;

  CheckVersionModel({required this.key, required this.value});

  factory CheckVersionModel.fromJson(Map<String, dynamic> json) {
    return CheckVersionModel(key: json['key'], value: json['value']);
  }

  Map<String, dynamic> toJson() {
    return {"key": key, "value": value};
  }
}

class CheckVersionWithMeta {
  final Meta meta;
  final List<String> data;

  CheckVersionWithMeta({required this.meta, required this.data});

  factory CheckVersionWithMeta.fromJson(Map<String, dynamic> json) {
    return CheckVersionWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<String>.from(json['data']),
    );
  }
}
