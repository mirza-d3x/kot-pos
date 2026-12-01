import 'dart:math';

import 'package:dio/dio.dart';

class RetryInterceptor extends Interceptor {
  RetryInterceptor(
    this._dio, {
    this.maxRetries = 2,
    this.baseDelay = const Duration(milliseconds: 500),
    Future<void> Function(Duration delay)? wait,
    Random? random,
  }) : _wait = wait ?? Future<void>.delayed,
       _random = random ?? Random();

  static const _attemptKey = 'retry_attempt';
  static const _temporaryStatusCodes = {502, 503, 504};

  final Dio _dio;
  final int maxRetries;
  final Duration baseDelay;
  final Future<void> Function(Duration delay) _wait;
  final Random _random;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = options.extra[_attemptKey] as int? ?? 0;
    if (attempt >= maxRetries || !_canRetry(err)) return handler.next(err);

    await _wait(_delayBefore(attempt));
    options.extra[_attemptKey] = attempt + 1;
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _canRetry(DioException error) {
    if (error.requestOptions.method != 'GET') return false;
    return switch (error.type) {
      DioExceptionType.connectionError ||
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => true,
      DioExceptionType.badResponse => _temporaryStatusCodes.contains(
        error.response?.statusCode,
      ),
      _ => false,
    };
  }

  Duration _delayBefore(int attempt) {
    final backoff = baseDelay * (1 << attempt);
    final jitter = Duration(
      milliseconds: _random.nextInt(baseDelay.inMilliseconds + 1),
    );
    return backoff + jitter;
  }
}
