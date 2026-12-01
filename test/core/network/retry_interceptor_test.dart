import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/network/retry_interceptor.dart';

import '../../helpers/scripted_http_adapter.dart';

void main() {
  late List<Duration> waits;

  Dio dioWith(ScriptedHttpAdapter adapter) {
    final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      RetryInterceptor(dio, wait: (delay) async => waits.add(delay)),
    );
    return dio;
  }

  setUp(() => waits = []);

  test('retries a GET after a 503 and returns the successful reply', () async {
    final adapter = ScriptedHttpAdapter([respondWith(503), respondWith(200)]);

    final response = await dioWith(adapter).get<Object?>('/menu');

    expect(response.statusCode, 200);
    expect(adapter.requests, hasLength(2));
  });

  test('retries a GET when the connection fails', () async {
    final adapter = ScriptedHttpAdapter([failToConnect(), respondWith(200)]);

    final response = await dioWith(adapter).get<Object?>('/menu');

    expect(response.statusCode, 200);
    expect(adapter.requests, hasLength(2));
  });

  test('stops after two extra attempts and reports the error', () async {
    final adapter = ScriptedHttpAdapter([respondWith(503)]);

    await expectLater(
      dioWith(adapter).get<Object?>('/menu'),
      throwsA(isA<DioException>()),
    );

    expect(adapter.requests, hasLength(3));
  });

  test('waits longer before each new attempt', () async {
    final adapter = ScriptedHttpAdapter([respondWith(503)]);

    await expectLater(
      dioWith(adapter).get<Object?>('/menu'),
      throwsA(isA<DioException>()),
    );

    expect(waits, hasLength(2));
    expect(waits.last, greaterThan(waits.first));
  });

  test('never repeats a POST, so an order cannot be sent twice', () async {
    final adapter = ScriptedHttpAdapter([respondWith(503), respondWith(200)]);

    await expectLater(
      dioWith(adapter).post<Object?>('/order'),
      throwsA(isA<DioException>()),
    );

    expect(adapter.requests, hasLength(1));
  });

  test('does not retry errors that will not fix themselves', () async {
    for (final status in [400, 401, 404, 500]) {
      final adapter = ScriptedHttpAdapter([respondWith(status)]);

      await expectLater(
        dioWith(adapter).get<Object?>('/menu'),
        throwsA(isA<DioException>()),
      );

      expect(adapter.requests, hasLength(1), reason: 'status $status');
    }
  });
}
