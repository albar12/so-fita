import '/path.dart';

class SignalBarModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  SignalBarModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory SignalBarModel.fromJson(Map<String, dynamic> json) {
    return SignalBarModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class SignalBarWithMeta {
  final Meta meta;
  final List<SignalBarModel> data;

  SignalBarWithMeta({required this.meta, required this.data});

  factory SignalBarWithMeta.fromJson(Map<String, dynamic> json) {
    return SignalBarWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<SignalBarModel>.from(json['data'].map((x) => SignalBarModel.fromJson(x))),
    );
  }
}
