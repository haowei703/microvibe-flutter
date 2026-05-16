import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import '../constants/api_constants.dart';
import '../utils/platform_utils.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/response_interceptor.dart';

@module
abstract class HttpClientModule {
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  @lazySingleton
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  InternetConnection get internetConnection => InternetConnection();

  @lazySingleton
  Dio dio(
    AuthInterceptor authInterceptor,
    ResponseInterceptor responseInterceptor,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(
          milliseconds: ApiConstants.connectTimeout,
        ),
        receiveTimeout: const Duration(
          milliseconds: ApiConstants.receiveTimeout,
        ),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'X-Platform': PlatformUtils.isIOS
              ? 'ios'
              : PlatformUtils.isAndroid
              ? 'android'
              : PlatformUtils.isWindows
              ? 'windows'
              : PlatformUtils.isMacOS
              ? 'macos'
              : PlatformUtils.isLinux
              ? 'linux'
              : 'web',
        },
      ),
    );

    dio.interceptors.addAll([
      authInterceptor,
      responseInterceptor,
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
      ),
    ]);

    return dio;
  }
}
