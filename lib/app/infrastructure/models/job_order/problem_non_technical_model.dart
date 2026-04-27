import '/path.dart';

class ProblemNonTechnicalModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final bool isDelete;

  ProblemNonTechnicalModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.isDelete,
  });

  factory ProblemNonTechnicalModel.fromJson(Map<String, dynamic> json) {
    return ProblemNonTechnicalModel(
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

class ProblemNonTechnicalModelWithMeta {
  final Meta meta;
  final List<ProblemNonTechnicalModel> data;

  ProblemNonTechnicalModelWithMeta({required this.meta, required this.data});

  factory ProblemNonTechnicalModelWithMeta.fromJson(Map<String, dynamic> json) {
    return ProblemNonTechnicalModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<ProblemNonTechnicalModel>.from(
        json['data'].map((x) => ProblemNonTechnicalModel.fromJson(x)),
      ),
    );
  }
}
