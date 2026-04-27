import '/path.dart';

class ProductModel {
  final int id;
  final String name;
  final String categoryId;
  final int version;
  final String? equipments;
  final bool snType;
  final int vendorId;
  final bool isDelete;

  ProductModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.version,
    this.equipments,
    required this.snType,
    required this.vendorId,
    required this.isDelete,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      categoryId: json['category_id'],
      version: json['version'],
      equipments: json['equipments'],
      snType: json['sn_type'],
      vendorId: json['vendor_id'],
      isDelete: json['is_delete'],
    );
  }

  static ProductModel toEmpty() {
    return ProductModel(
      id: 0,
      name: '',
      categoryId: "0",
      version: 0,
      snType: false,
      vendorId: 0,
      isDelete: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class ProductWithMeta {
  final Meta meta;
  final List<ProductModel> data;

  ProductWithMeta({required this.meta, required this.data});

  factory ProductWithMeta.fromJson(Map<String, dynamic> json) {
    return ProductWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List.from(json['data'].map((e) => ProductModel.fromJson(e))),
    );
  }
}
