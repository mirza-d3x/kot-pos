import 'dart:developer';

import 'package:dio/dio.dart';

class NetworkLogInterceptor extends Interceptor {
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _write(response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _write(err.requestOptions, '${err.response?.statusCode ?? err.type.name}');
    handler.next(err);
  }

  void _write(RequestOptions options, String outcome) {
    log('${options.method} ${options.path} -> $outcome', name: 'network');
  }
}
