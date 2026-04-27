import '/path.dart';

class MachineEquipmentModel {
  final int id;
  final int peripheralId;
  final String name;
  final int version;
  final int produkId;
  final int vendorId;
  final bool isDelete;
  bool value;

  MachineEquipmentModel({
    required this.id,
    required this.peripheralId,
    required this.name,
    required this.version,
    required this.produkId,
    required this.vendorId,
    required this.isDelete,
    this.value = false,
  });

  factory MachineEquipmentModel.fromJson(Map<String, dynamic> json) {
    return MachineEquipmentModel(
      id: json['id'],
      peripheralId: json['peripheral_id'],
      name: json['name'],
      version: json['version'],
      produkId: json['produk_id'],
      isDelete: json['is_delete'],
      vendorId: json['vendor_id'],
    );
  }

  static MachineEquipmentModel toEmpty() {
    return MachineEquipmentModel(
      id: 0,
      peripheralId: 0,
      name: '',
      version: 0,
      produkId: 0,
      vendorId: 0,
      isDelete: false,
      value: false,
    );
  }
}

class MachineEquipmentWithMeta {
  final Meta meta;
  final List<MachineEquipmentModel> data;

  MachineEquipmentWithMeta({required this.meta, required this.data});

  factory MachineEquipmentWithMeta.fromJson(Map<String, dynamic> json) {
    return MachineEquipmentWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((e) => MachineEquipmentModel.fromJson(e))),
    );
  }
}
