import '/path.dart';

class BankModel {
  final int id;
  final String name;
  final String vendorId;
  final int version;
  final bool isDelete;

  BankModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory BankModel.fromJson(Map<String, dynamic> json) {
    return BankModel(
      id: json['id'],
      name: json['name'],
      vendorId: json['vendor_id'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class BankWithMeta {
  final Meta meta;
  final List<BankModel> data;

  BankWithMeta({required this.meta, required this.data});

  factory BankWithMeta.fromJson(Map<String, dynamic> json) {
    return BankWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<BankModel>.from(json['data'].map((x) => BankModel.fromJson(x))),
    );
  }
}
