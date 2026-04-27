import '/path.dart';

class OtherBankEdcModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;
  bool value;

  OtherBankEdcModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory OtherBankEdcModel.fromJson(Map<String, dynamic> json) {
    return OtherBankEdcModel(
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

class OtherBankEdcWithMeta {
  final Meta meta;
  final List<OtherBankEdcModel> data;
  OtherBankEdcWithMeta({required this.meta, required this.data});

  factory OtherBankEdcWithMeta.fromJson(Map<String, dynamic> json) {
    return OtherBankEdcWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => OtherBankEdcModel.fromJson(x))),
    );
  }
}
