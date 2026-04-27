import '/path.dart';

class JobTypeModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final int categoryJobId;
  final bool isWithdrawal;
  final bool isDelete;

  JobTypeModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.categoryJobId,
    required this.isWithdrawal,
    required this.isDelete,
  });

  factory JobTypeModel.fromJson(Map<String, dynamic> json) {
    return JobTypeModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      categoryJobId: json['kategori_job_id'],
      isWithdrawal: json['is_withdrawal'],
      isDelete: json['is_delete'],
    );
  }
}

class JobTypeWithMeta {
  final Meta meta;
  final List<JobTypeModel> data;

  JobTypeWithMeta({required this.meta, required this.data});

  factory JobTypeWithMeta.fromJson(Map<String, dynamic> json) {
    return JobTypeWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => JobTypeModel.fromJson(x))),
    );
  }
}
