import '/path.dart';

class EdcCommunicationTypeModel {
  final int id;
  final String name;
  final int version;
  final int edcTypeId;
  final int vendorId;
  final bool isDelete;

  EdcCommunicationTypeModel({
    required this.id,
    required this.name,
    required this.version,
    required this.edcTypeId,
    required this.vendorId,
    required this.isDelete,
  });

  factory EdcCommunicationTypeModel.fromJson(Map<String, dynamic> json) {
    return EdcCommunicationTypeModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      edcTypeId: json['edc_type_id'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class EdcCommunicationTypeWithMeta {
  final Meta meta;
  final List<EdcCommunicationTypeModel> data;

  EdcCommunicationTypeWithMeta({required this.meta, required this.data});

  factory EdcCommunicationTypeWithMeta.fromJson(Map<String, dynamic> json) {
    return EdcCommunicationTypeWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<EdcCommunicationTypeModel>.from(
        json['data'].map((x) => EdcCommunicationTypeModel.fromJson(x)),
      ),
    );
  }
}
