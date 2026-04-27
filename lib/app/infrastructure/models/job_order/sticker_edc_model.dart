import '/path.dart';

class StickerEdcModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  StickerEdcModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory StickerEdcModel.fromJson(Map<String, dynamic> json) {
    return StickerEdcModel(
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

class StickerEdcWithMeta {
  final Meta meta;
  final List<StickerEdcModel> data;

  StickerEdcWithMeta({required this.meta, required this.data});

  factory StickerEdcWithMeta.fromJson(Map<String, dynamic> json) {
    return StickerEdcWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<StickerEdcModel>.from(json['data'].map((x) => StickerEdcModel.fromJson(x))),
    );
  }
}
