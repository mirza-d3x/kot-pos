import 'package:dio/dio.dart';
import 'package:kot_pos/core/error/failure.dart';

extension FailureMapper on DioException {
  Failure toFailure() => switch (type) {
    DioExceptionType.connectionError => const NetworkFailure(),
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => const TimeoutFailure(),
    DioExceptionType.badResponse => _responseFailure(),
    _ => const UnexpectedFailure(),
  };

  Failure _responseFailure() {
    final status = response?.statusCode;
    final message = switch (response?.data) {
      {'message': final String message} when message.isNotEmpty => message,
      _ => null,
    };

    if (status != 401) {
      return ServerFailure(message ?? 'Server error ($status)');
    }
    return message == null
        ? const UnauthorizedFailure()
        : UnauthorizedFailure(message);
  }
}
