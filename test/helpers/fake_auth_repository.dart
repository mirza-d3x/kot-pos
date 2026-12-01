import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';
import 'package:kot_pos/features/auth/domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository(this._session);

  final SessionManager _session;
  Result<void> result = const Success(null);

  @override
  Future<Result<void>> signIn(LoginCredentials credentials) async => result;

  @override
  Future<void> signOut() => _session.end();
}
