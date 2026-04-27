class BaseResponseFailure {
  final Meta meta;
  final List<DetailsError>? details;

  const BaseResponseFailure({this.meta = const Meta(), this.details});

  factory BaseResponseFailure.fromJson(Map<String, dynamic> json) {
    return BaseResponseFailure(
      meta: Meta.fromJson(json['meta']),
      details:
          json['details'] != null
              ? List<DetailsError>.from(json['details'].map((x) => DetailsError.fromJson(x)))
              : [],
    );
  }
}

class DetailsError {
  final String message;
  final String field;
  final String validation;

  const DetailsError({this.message = '', this.field = '', this.validation = ''});

  factory DetailsError.fromJson(Map<String, dynamic> json) {
    return DetailsError(
      message: json['message'],
      field: json['field'],
      validation: json['validation'],
    );
  }
}

class Meta {
  final int status;
  final String message;
  final int? page;
  final int? perPage;
  final int? lastPage;
  final int? total;
  final int? versionData;
  final int? isRead;

  const Meta({
    this.status = 500,
    this.message = '',
    this.page,
    this.perPage,
    this.lastPage,
    this.total,
    this.versionData,
    this.isRead,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      status: json['status'],
      message: json['message'],
      page: json['page'],
      perPage: json['per_page'],
      lastPage: json['last_page'],
      total: json['total'],
      versionData: json['version_data'],
      isRead: json['is_read'],
    );
  }

  static Meta empty() {
    return const Meta(status: 0, message: '', page: 1, perPage: 10, lastPage: 1);
  }

  // copy with
  Meta copyWith({
    int? status,
    String? message,
    int? page,
    int? lastPage,
    int? total,
    int? versionData,
  }) {
    return Meta(
      status: status ?? this.status,
      message: message ?? this.message,
      page: page ?? this.page,
      perPage: perPage ?? this.perPage,
      total: total ?? this.total,
      versionData: versionData ?? this.versionData,
    );
  }

  @override
  String toString() {
    return 'Meta{status: $status, message: $message, page: $page, perPage: $perPage, total: $total, versionData: $versionData}';
  }
}
