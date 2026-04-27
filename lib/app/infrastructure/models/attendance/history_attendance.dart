import '/path.dart';

class HistoryAttendanceModel {
  final int id;
  final int date;
  final int clockIn;
  final int? clockOut;
  final bool isLate;
  final String? information;

  HistoryAttendanceModel({
    required this.id,
    required this.date,
    required this.clockIn,
    this.clockOut,
    required this.isLate,
    this.information,
  });

  factory HistoryAttendanceModel.fromJson(Map<String, dynamic> json) {
    return HistoryAttendanceModel(
      id: json['id'],
      date: json['date'],
      clockIn: json['clock_in'],
      clockOut: json['clock_out'],
      isLate: json['isLate'],
      information: json['keterangan'],
    );
  }
}

class HistoryAttendanceWithMeta {
  final Meta meta;
  final List<HistoryAttendanceModel> data;

  HistoryAttendanceWithMeta({required this.meta, required this.data});

  factory HistoryAttendanceWithMeta.fromJson(Map<String, dynamic> json) {
    return HistoryAttendanceWithMeta(
      meta: Meta.fromJson(json['meta']),
      data: List<HistoryAttendanceModel>.from(
        json['data'].map((x) => HistoryAttendanceModel.fromJson(x)),
      ),
    );
  }
}
