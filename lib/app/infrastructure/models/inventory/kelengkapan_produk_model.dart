import '/path.dart';

class KelengkapanProdukModel {
  final int id;
  final String name;
  late bool value;

  KelengkapanProdukModel({required this.id, required this.name, this.value = false});

  factory KelengkapanProdukModel.fromJson(Map<String, dynamic> json) {
    return KelengkapanProdukModel(id: json['id'], name: json['name']);
  }
}

class KelengkapanProdukModelWithMeta {
  final Meta meta;
  final List<KelengkapanProdukModel> data;

  KelengkapanProdukModelWithMeta({required this.meta, required this.data});

  factory KelengkapanProdukModelWithMeta.fromJson(Map<String, dynamic> json) {
    return KelengkapanProdukModelWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<KelengkapanProdukModel>.from(
        json['data'].map((e) => KelengkapanProdukModel.fromJson(e)),
      ),
    );
  }
}
