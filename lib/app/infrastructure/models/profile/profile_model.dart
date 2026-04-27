class ProfileModel {
  final String attendance;
  final String late;
  final int age;
  final TodayModel todayModel;

  ProfileModel({
    required this.attendance,
    required this.late,
    required this.age,
    required this.todayModel,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      attendance: json['attendance'],
      late: json['late'],
      age: json['age'],
      todayModel: TodayModel.fromJson(json['today']),
    );
  }

  static ProfileModel toEmpty() {
    return ProfileModel(attendance: "0", late: "0", age: 0, todayModel: TodayModel.toEmpty());
  }
}

class TodayModel {
  final int joPending;
  final int joKendala;
  final AttendanceModel attendanceModel;
  final JoDoneModel joDoneModel;

  TodayModel({
    required this.joPending,
    required this.joKendala,
    required this.attendanceModel,
    required this.joDoneModel,
  });

  factory TodayModel.fromJson(Map<String, dynamic> json) {
    return TodayModel(
      joPending: json['jo_pending'],
      joKendala: json['jo_kendala'],
      attendanceModel: AttendanceModel.fromJson(json['attendance']),
      joDoneModel: JoDoneModel.fromJson(json['jo_done']),
    );
  }

  static TodayModel toEmpty() {
    return TodayModel(
      joPending: 0,
      joKendala: 0,
      attendanceModel: AttendanceModel.toEmpty(),
      joDoneModel: JoDoneModel.toEmpty(),
    );
  }
}

class AttendanceModel {
  final String? jamMasuk;
  final String? jamPulang;

  AttendanceModel({required this.jamMasuk, required this.jamPulang});

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(jamMasuk: json['jam_masuk'], jamPulang: json['jam_pulang']);
  }

  static AttendanceModel toEmpty() {
    return AttendanceModel(jamMasuk: "", jamPulang: "");
  }
}

class JoDoneModel {
  final int jumlahJo;
  final int percentage;

  JoDoneModel({required this.jumlahJo, required this.percentage});

  factory JoDoneModel.fromJson(Map<String, dynamic> json) {
    return JoDoneModel(jumlahJo: json['jumlah_jo'], percentage: json['percentage']);
  }

  static JoDoneModel toEmpty() {
    return JoDoneModel(jumlahJo: 0, percentage: 0);
  }
}
