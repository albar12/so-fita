import '/path.dart';

class StickerBankModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  StickerBankModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory StickerBankModel.fromJson(Map<String, dynamic> json) {
    return StickerBankModel(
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

class StickerBankWithMeta {
  final Meta meta;
  final List<StickerBankModel> data;

  StickerBankWithMeta({required this.meta, required this.data});

  factory StickerBankWithMeta.fromJson(Map<String, dynamic> json) {
    return StickerBankWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<StickerBankModel>.from(json['data'].map((x) => StickerBankModel.fromJson(x))),
    );
  }
}
