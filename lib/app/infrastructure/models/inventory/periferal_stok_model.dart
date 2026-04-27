import '/path.dart';

class PeriferalStokModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;
  late int? qty;
  late int? dateReceive;
  PeriferalStokModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
    this.qty = 0,
    this.dateReceive,
  });

  factory PeriferalStokModel.fromJson(Map<String, dynamic> json) {
    return PeriferalStokModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  static PeriferalStokModel toEmpty() {
    return PeriferalStokModel(id: 0, name: '', version: 0, isDelete: false, qty: 0, dateReceive: 0);
  }
}

class PeriferalStokWithMeta {
  final Meta meta;
  final List<PeriferalStokModel> data;

  PeriferalStokWithMeta({required this.meta, required this.data});

  factory PeriferalStokWithMeta.fromJson(Map<String, dynamic> json) {
    return PeriferalStokWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<PeriferalStokModel>.from(json['data'].map((x) => PeriferalStokModel.fromJson(x))),
    );
  }
}
