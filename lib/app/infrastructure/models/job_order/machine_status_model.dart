import '/path.dart';

class MachineStatusModel {
  final int id;
  final String name;
  final int version;
  final bool isDelete;
  MachineStatusModel({
    required this.id,
    required this.name,
    required this.version,
    required this.isDelete,
  });

  factory MachineStatusModel.fromJson(Map<String, dynamic> json) {
    return MachineStatusModel(
      id: json['id'],
      name: json['name'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }
}

class MachineStatusWithMeta {
  final Meta meta;
  final List<MachineStatusModel> data;

  MachineStatusWithMeta({required this.meta, required this.data});

  factory MachineStatusWithMeta.fromJson(Map<String, dynamic> json) {
    return MachineStatusWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((e) => MachineStatusModel.fromJson(e))),
    );
  }
}
