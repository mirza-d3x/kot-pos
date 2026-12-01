import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';
import 'package:kot_pos/features/auth/presentation/cubit/auth_cubit.dart';

import '../../helpers/fake_auth_repository.dart';
import '../../helpers/in_memory_token_storage.dart';

void main() {
  const credentials = LoginCredentials(
    branchId: 2,
    counterId: 1,
    seriesId: 1,
    password: 'secret',
  );
  late SessionManager session;
  late FakeAuthRepository repository;

  setUp(() {
    session = SessionManager(InMemoryTokenStorage());
    repository = FakeAuthRepository(session);
  });

  test('starts signed in when a token was restored', () async {
    await session.start('saved');

    expect(AuthCubit(repository, session).state, const AuthSignedIn());
  });

  blocTest<AuthCubit, AuthState>(
    'signs in',
    build: () => AuthCubit(repository, session),
    act: (cubit) => cubit.signIn(credentials),
    expect: () => const [AuthSigningIn(), AuthSignedIn()],
  );

  blocTest<AuthCubit, AuthState>(
    'stays signed out and explains a refused sign in',
    setUp: () => repository.result = const Failed(ServerFailure('Wrong')),
    build: () => AuthCubit(repository, session),
    act: (cubit) => cubit.signIn(credentials),
    expect: () => const [AuthSigningIn(), AuthSignedOut(message: 'Wrong')],
  );

  blocTest<AuthCubit, AuthState>(
    'returns to sign in when the session expires',
    setUp: () => session.start('old'),
    build: () => AuthCubit(repository, session),
    act: (_) => session.expire(),
    expect: () => const [
      AuthSignedOut(message: 'Your session expired. Please sign in again.'),
    ],
  );

  blocTest<AuthCubit, AuthState>(
    'signs out',
    setUp: () => session.start('old'),
    build: () => AuthCubit(repository, session),
    act: (cubit) => cubit.signOut(),
    expect: () => const [AuthSignedOut()],
  );
}
