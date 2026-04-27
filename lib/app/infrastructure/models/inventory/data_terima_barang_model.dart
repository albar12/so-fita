class DataTerimaBarangModel {
  final int id;
  final String sn;
  final String kelengkapan;
  final String kelengkapanNama;
  final String status;

  DataTerimaBarangModel({
    required this.id,
    required this.sn,
    required this.kelengkapan,
    required this.kelengkapanNama,
    required this.status,
  });

  factory DataTerimaBarangModel.fromJson(Map<String, dynamic> json) {
    return DataTerimaBarangModel(
      id: json['id'],
      sn: json['sn'],
      kelengkapan: json['kelengkapan'],
      kelengkapanNama: json['kelengkapan_nama'],
      status: json['status'],
    );
  }
}
