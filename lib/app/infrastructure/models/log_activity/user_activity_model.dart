class UserActivityModel {
  final String id;
  final String header;
  final String sidebar;
  final String action;
  final String keterangan;
  final String jsonDataNew;
  final String jsonDataOld;
  final String? aktifitas;
  final String? errorAktifitas;
  final int waktuAktifitasMobile;
  final bool isSync;

  UserActivityModel({
    required this.id,
    required this.header,
    required this.sidebar,
    required this.action,
    required this.keterangan,
    required this.jsonDataNew,
    required this.jsonDataOld,
    this.aktifitas,
    this.errorAktifitas,
    required this.waktuAktifitasMobile,
    required this.isSync,
  });

  Map<String, dynamic> toJson() {
    return {
      "header": header,
      "sidebar": sidebar,
      "action": action,
      "keterangan": keterangan,
      "json_data_new": jsonDataNew,
      "json_data_old": jsonDataOld,
      "aktifitas": aktifitas,
      "error_aktifitas": errorAktifitas,
      "waktu_Aktifitas_mobile": waktuAktifitasMobile,
    };
  }
}
