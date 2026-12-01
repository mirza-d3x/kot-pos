import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/scripted_http_adapter.dart';

void main() {
  const credentials = LoginCredentials(
    branchId: 2,
    counterId: 1,
    seriesId: 1,
    password: 'secret',
  );
  late SessionManager session;
  late ScriptedHttpAdapter adapter;

  Future<Result<void>> signIn(ScriptedReply reply) {
    adapter = ScriptedHttpAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
      ..httpClientAdapter = adapter;
    return AuthRepositoryImpl(dio, session).signIn(credentials);
  }

  setUp(() => session = SessionManager(InMemoryTokenStorage()));

  test('posts the credentials in the documented shape', () async {
    await signIn(respondWith(200, '{"accessToken": "abc"}'));

    expect(adapter.requests.single.path, '/auth/pos-login');
    expect(adapter.requests.single.data, {
      'branchId': 2,
      'counterId': 1,
      'seriesId': 1,
      'password': 'secret',
    });
  });

  test('starts a session with the access token', () async {
    final result = await signIn(respondWith(200, '{"accessToken": "abc"}'));

    expect(result, isA<Success<void>>());
    expect(session.token, 'abc');
  });

  test('fails when the reply carries no token', () async {
    final result = await signIn(respondWith(200, '{"user": {}}'));

    expect(result, isA<Failed<void>>());
    expect(session.isActive, isFalse);
  });

  test('shows why the server refused the sign in', () async {
    final result = await signIn(
      respondWith(401, '{"message": "Invalid username or password"}'),
    );

    final failure = (result as Failed<void>).failure;
    expect(failure, isA<UnauthorizedFailure>());
    expect(failure.message, 'Invalid username or password');
  });
}
