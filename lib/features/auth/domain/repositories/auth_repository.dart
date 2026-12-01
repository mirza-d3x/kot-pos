import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';

abstract interface class AuthRepository {
  Future<Result<void>> signIn(LoginCredentials credentials);

  Future<void> signOut();
}
