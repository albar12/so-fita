import '/path.dart';

class MerchantEnvironmentCheckModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  MerchantEnvironmentCheckModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory MerchantEnvironmentCheckModel.fromJson(Map<String, dynamic> json) {
    return MerchantEnvironmentCheckModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class MerchantEnvironmentCheckWithMeta {
  final Meta meta;
  final List<MerchantEnvironmentCheckModel> data;
  MerchantEnvironmentCheckWithMeta({required this.meta, required this.data});

  factory MerchantEnvironmentCheckWithMeta.fromJson(Map<String, dynamic> json) {
    return MerchantEnvironmentCheckWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => MerchantEnvironmentCheckModel.fromJson(x))),
    );
  }
}
