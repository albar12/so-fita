class UpdateSignatureModel {
  final String? signature;
  final String? profile;
  UpdateSignatureModel({this.signature, this.profile});

  factory UpdateSignatureModel.fromJson(Map<String, dynamic> json) {
    return UpdateSignatureModel(signature: json['foto_ttd'], profile: json['foto']);
  }
}
