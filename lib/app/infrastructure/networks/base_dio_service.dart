import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:realm/realm.dart';
import '/path.dart';

/// class [BaseDioService] digunakan untuk menampung client dio
/// client ini digunakan untuk mengirimkan request ke server
class BaseDioService {
  /// variable dio ini dibuat private agar tidak bisa diakses secara langsung
  /// untuk dapat diakses pada class lain, harus menggunakan method getter
  final Dio _dio = Dio();
  Dio get dio => _dio;

  final String? timezoneParam;

  /// constructor [BaseDioService] ini dibuat untuk menampung client dio dan dilempar kembali ke private variable _dio
  /// didalam nya juga di deklarasikan options default untuk dio seperti
  /// 1. Base URL
  /// 2. content type
  /// 3. connect, send, receive timeout
  /// 4. followredirects
  /// 5. headers yang berisikan accept dan token (sementara di hilangkan, bagian ini didapatkan dari pref token)
  BaseDioService({this.timezoneParam}) {
    initDio();
  }

  Future<void> initDio() async {
    dio.options.baseUrl = AppConfig.baseURL;
    dio.options.contentType = 'application/json';
    dio.options.connectTimeout = const Duration(minutes: 2);
    dio.options.sendTimeout = const Duration(minutes: 2);
    dio.options.receiveTimeout = const Duration(minutes: 2);
    dio.options.followRedirects = false;
    dio.options.headers = {"Accept": "application/json"};
    dio.interceptors.add(BaseDioLogger.logger);

    customInfoLog("init dio service");
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    dio.options.headers["X-Version"] = packageInfo.version;
    customInfoLog("version: $packageInfo.version");
    if (timezoneParam != null) {
      customInfoLog("timezone: $timezoneParam");
      dio.options.headers["X-Timezone"] = timezoneParam;
    } else {
      final storage = BaseStorage(storage: const FlutterSecureStorage());
      // var timezone = await const TimeZonLocalService().getTimeZone();
      var timezone = await storage.getString('timezone');
      customInfoLog("timezone: $timezone");
      if (timezone != null) {
        dio.options.headers["X-Timezone"] = timezoneParam ?? timezone;
      }
    }
  }

  Future<Either<E, T>> baseFunction<E, T>({
    T Function(Map<String, dynamic> data)? fromJson,
    T Function(Meta? meta, List<dynamic> data)? fromJsonList,
    required E Function(Map<String, dynamic> data) fromJsonError,
    required Future<Response> responseMethod,
    required String uri,
    String customLog = "",
    List<String> keyData = const [],
    // with meta for from json list
    bool withMetaList = true,
  }) async {
    final config = AppRealmConfig.make();
    Realm realm = Realm(config);
    final appDatabase = AppDatabase(realm);
    try {
      // asynchronously get response
      var response = await responseMethod;
      // --
      // mapping to 'data' and 'meta'
      var data = response.data;
      for (var key in keyData) {
        if (data.containsKey(key)) {
          data = data[key];
        }
      }
      // return Data with conditional
      // if fromJson is null then return fromJsonList
      // fromJsonList have 2 param [meta, data]
      if (fromJson != null) {
        return Right(fromJson(data));
      } else {
        if (fromJsonList != null) {
          return Right(
            withMetaList
                ? fromJsonList(Meta.fromJson(response.data['meta']), data)
                : fromJsonList(null, data),
          );
        }
      }

      throw Exception("Error Base Function");
    } on DioException catch (e, stackTrace) {
      customErrorLog("error dio: $e");
      customErrorLog("error type : ${e.type}");
      customSentryLog(e, stackTrace);

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.connectionError) {
        return Left(
          fromJsonError({
            "meta": {"message": "Koneksi Bermasalah, Silahkan Coba Lagi", "status": 408},
          }),
        );
      }

      // jika error dio connection error maka mengembalikan error
      if (e.type == DioExceptionType.connectionError) {
        return Left(
          fromJsonError({
            "meta": {"message": "Koneksi Bermasalah, Silahkan Coba Lagi", "status": 408},
          }),
        );
      }
      // jika error tidak di ketahui maka akan mengembalikan error 500
      return Left(
        fromJsonError({
          "meta": {
            "message":
                e.response!.data['meta']['message'] ??
                'Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS',
            "status": e.response!.data['meta']['status'] ?? 500,
          },
          if (e.response!.data['details'] != null) 'details': e.response!.data['details'],
        }),
      );
    } catch (e, stackTrace) {
      customErrorLog("error catch: $e");
      customSentryLog(e, stackTrace);
      return Left(
        fromJsonError({
          "meta": {
            "message": '[002] Terjadi Kesalahan Silahkan Coba lagi dan Hubungi CS',
            "status": 500,
          },
        }),
      );
    }
  }
}
