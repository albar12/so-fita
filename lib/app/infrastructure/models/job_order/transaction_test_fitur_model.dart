import '/path.dart';

class TransactionTestFiturModel {
  final int id;
  final String name;
  final int version;
  final int vendorId;
  final int bankId;
  final bool isDelete;
  int value;

  TransactionTestFiturModel({
    required this.id,
    required this.name,
    required this.version,
    required this.vendorId,
    required this.bankId,
    required this.isDelete,
    this.value = 0,
  });

  factory TransactionTestFiturModel.fromJson(Map<String, dynamic> json) {
    return TransactionTestFiturModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      vendorId: json['vendor_id'],
      bankId: json['id_bank'],
      isDelete: json['is_delete'],
    );
  }
}

class TransactionTestFiturWithMeta {
  final Meta meta;
  final List<TransactionTestFiturModel> data;
  TransactionTestFiturWithMeta({required this.meta, required this.data});

  factory TransactionTestFiturWithMeta.fromJson(Map<String, dynamic> json) {
    return TransactionTestFiturWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((x) => TransactionTestFiturModel.fromJson(x))),
    );
  }
}
