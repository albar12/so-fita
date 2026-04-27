import '/path.dart';

class VideoModel {
  final int id;
  final String name;
  final int duration;
  final int vendorId;
  final int version;
  final bool isDelete;

  VideoModel({
    required this.id,
    required this.name,
    required this.duration,
    required this.vendorId,
    required this.version,
    required this.isDelete,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      name: json['name'],
      duration: json['duration'],
      vendorId: json['vendor_id'],
      version: json['version'],
      isDelete: json['is_delete'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class VideoWithMeta {
  final Meta meta;
  final List<VideoModel> data;

  VideoWithMeta({required this.meta, required this.data});

  factory VideoWithMeta.fromJson(Map<String, dynamic> json) {
    return VideoWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<VideoModel>.from(json['data'].map((x) => VideoModel.fromJson(x))),
    );
  }
}
