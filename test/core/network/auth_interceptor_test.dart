import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/network/auth_interceptor.dart';
import 'package:kot_pos/core/session/session_manager.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/scripted_http_adapter.dart';

void main() {
  late SessionManager session;

  Dio dioWith(ScriptedHttpAdapter adapter) {
    final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(AuthInterceptor(session));
    return dio;
  }

  setUp(() => session = SessionManager(InMemoryTokenStorage()));

  test('adds the bearer token when signed in', () async {
    await session.start('abc');
    final adapter = ScriptedHttpAdapter([respondWith(200)]);

    await dioWith(adapter).get<Object?>('/menu');

    expect(adapter.requests.single.headers['Authorization'], 'Bearer abc');
  });

  test('sends no authorization header when signed out', () async {
    final adapter = ScriptedHttpAdapter([respondWith(200)]);

    await dioWith(adapter).get<Object?>('/menu');

    expect(adapter.requests.single.headers, isNot(contains('Authorization')));
  });

  test('ends the session when the server rejects the token', () async {
    await session.start('expired');
    final adapter = ScriptedHttpAdapter([respondWith(401)]);

    await expectLater(
      dioWith(adapter).get<Object?>('/menu'),
      throwsA(isA<DioException>()),
    );

    expect(session.isActive, isFalse);
  });
}
