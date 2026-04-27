import '/path.dart';

class MerchantConditionsModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  MerchantConditionsModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory MerchantConditionsModel.fromJson(Map<String, dynamic> json) {
    return MerchantConditionsModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }
}

class MerchantConditionsWithMeta {
  final Meta meta;
  final List<MerchantConditionsModel> data;

  MerchantConditionsWithMeta({required this.meta, required this.data});

  factory MerchantConditionsWithMeta.fromJson(Map<String, dynamic> json) {
    return MerchantConditionsWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<MerchantConditionsModel>.from(
        json['data'].map((x) => MerchantConditionsModel.fromJson(x)),
      ),
    );
  }
}
