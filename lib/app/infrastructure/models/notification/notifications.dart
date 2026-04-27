import '/path.dart';

class NotificationsModel {
  final int id;
  final String title;
  final String description;
  final int createTime;
  final bool isRead;

  NotificationsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createTime,
    required this.isRead,
  });

  factory NotificationsModel.fromJson(Map<String, dynamic> json) {
    return NotificationsModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      createTime: json['create_time'],
      isRead: json['is_read'],
    );
  }
}

class NotificationsWithMeta {
  final Meta meta;
  final List<NotificationsModel> data;

  NotificationsWithMeta({required this.meta, required this.data});

  factory NotificationsWithMeta.fromJson(Map<String, dynamic> json) {
    return NotificationsWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<NotificationsModel>.from(json['data'].map((x) => NotificationsModel.fromJson(x))),
    );
  }
}
