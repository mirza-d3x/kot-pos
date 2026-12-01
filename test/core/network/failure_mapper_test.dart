import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/network/failure_mapper.dart';

void main() {
  final request = RequestOptions(path: '/menu');

  DioException errorOf(DioExceptionType type) {
    return DioException(requestOptions: request, type: type);
  }

  DioException responseError(int status, [Object? body]) {
    return DioException.badResponse(
      statusCode: status,
      requestOptions: request,
      response: Response<Object?>(
        requestOptions: request,
        statusCode: status,
        data: body,
      ),
    );
  }

  test('reports no connection', () {
    final failure = errorOf(DioExceptionType.connectionError).toFailure();

    expect(failure, isA<NetworkFailure>());
  });

  test('reports every kind of timeout', () {
    for (final type in [
      DioExceptionType.connectionTimeout,
      DioExceptionType.sendTimeout,
      DioExceptionType.receiveTimeout,
    ]) {
      expect(errorOf(type).toFailure(), isA<TimeoutFailure>());
    }
  });

  test('reports a rejected token', () {
    expect(responseError(401).toFailure(), isA<UnauthorizedFailure>());
  });

  test('explains a rejected sign in with the server message', () {
    final failure = responseError(401, {
      'message': 'Invalid username or password',
    }).toFailure();

    expect(failure.message, 'Invalid username or password');
  });

  test('shows the message sent by the server', () {
    final failure = responseError(400, {
      'message': 'Day is closed',
    }).toFailure();

    expect(failure, isA<ServerFailure>());
    expect(failure.message, 'Day is closed');
  });

  test('falls back to the status code when there is no message', () {
    final failure = responseError(500, '<html></html>').toFailure();

    expect(failure.message, 'Server error (500)');
  });

  test('reports anything else as unexpected', () {
    final failure = errorOf(DioExceptionType.unknown).toFailure();

    expect(failure, isA<UnexpectedFailure>());
  });
}
