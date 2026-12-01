import 'package:dio/dio.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/network/failure_mapper.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';
import 'package:kot_pos/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dio, this._session);

  final Dio _dio;
  final SessionManager _session;

  @override
  Future<Result<void>> signIn(LoginCredentials credentials) async {
    try {
      final response = await _dio.post<Object?>(
        '/auth/pos-login',
        data: {
          'branchId': credentials.branchId,
          'counterId': credentials.counterId,
          'seriesId': credentials.seriesId,
          'password': credentials.password,
        },
      );
      return await _startSession(response.data);
    } on DioException catch (error) {
      return Failed(error.toFailure());
    }
  }

  @override
  Future<void> signOut() => _session.end();

  Future<Result<void>> _startSession(Object? body) async {
    if (body case {'accessToken': final String token} when token.isNotEmpty) {
      await _session.start(token);
      return const Success(null);
    }
    return const Failed(
      ServerFailure('The server did not return a sign in token.'),
    );
  }
}
