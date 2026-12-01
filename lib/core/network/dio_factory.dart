import 'package:dio/dio.dart';
import 'package:kot_pos/core/config/app_config.dart';
import 'package:kot_pos/core/network/auth_interceptor.dart';
import 'package:kot_pos/core/network/network_log_interceptor.dart';
import 'package:kot_pos/core/network/retry_interceptor.dart';
import 'package:kot_pos/core/session/session_manager.dart';

Dio createDio(AppConfig config, SessionManager session) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'accept': '*/*', 'clientDb': config.clientDb},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(session),
    RetryInterceptor(dio),
    if (config.logNetwork) NetworkLogInterceptor(),
  ]);
  return dio;
}
