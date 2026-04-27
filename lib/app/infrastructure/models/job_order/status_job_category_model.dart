import '/path.dart';

class StatusJobCategoryModel {
  final int id;
  final String name;
  final int version;
  final int statusJobId;
  final int vendorId;
  final int jobTypeId;
  final int bankId;
  final bool isDelete;

  StatusJobCategoryModel({
    required this.id,
    required this.name,
    required this.version,
    required this.statusJobId,
    required this.vendorId,
    required this.jobTypeId,
    required this.bankId,
    required this.isDelete,
  });

  factory StatusJobCategoryModel.fromJson(Map<String, dynamic> json) {
    return StatusJobCategoryModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      statusJobId: json['status_job_id'],
      vendorId: json['vendor_id'],
      jobTypeId: json['jenis_job_id'],
      bankId: json['id_bank'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class StatusJobCategoryWithMeta {
  final Meta meta;
  final List<StatusJobCategoryModel> data;

  StatusJobCategoryWithMeta({required this.meta, required this.data});

  factory StatusJobCategoryWithMeta.fromJson(Map<String, dynamic> json) {
    return StatusJobCategoryWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<StatusJobCategoryModel>.from(
        json['data'].map((x) => StatusJobCategoryModel.fromJson(x)),
      ),
    );
  }
}
