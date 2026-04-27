import '/path.dart';

class TransactionTestCasesModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final int jobTypeId;
  final bool isDelete;
  bool value;

  TransactionTestCasesModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.jobTypeId,
    required this.isDelete,
    this.value = false,
  });

  factory TransactionTestCasesModel.fromJson(Map<String, dynamic> json) {
    return TransactionTestCasesModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      jobTypeId: json['jenis_job_id'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "value": value};
  }
}

class TransactionTestCasesWithMeta {
  final Meta meta;
  final List<TransactionTestCasesModel> data;
  TransactionTestCasesWithMeta({required this.meta, required this.data});

  factory TransactionTestCasesWithMeta.fromJson(Map<String, dynamic> json) {
    return TransactionTestCasesWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => TransactionTestCasesModel.fromJson(x))),
    );
  }
}
