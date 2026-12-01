import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';
import 'package:kot_pos/features/auth/domain/repositories/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository, SessionManager session)
    : super(session.isActive ? const AuthSignedIn() : const AuthSignedOut()) {
    _expirations = session.expirations.listen(
      (_) => emit(
        const AuthSignedOut(
          message: 'Your session expired. Please sign in again.',
        ),
      ),
    );
  }

  final AuthRepository _repository;
  late final StreamSubscription<void> _expirations;

  Future<void> signIn(LoginCredentials credentials) async {
    if (state is AuthSigningIn) return;

    emit(const AuthSigningIn());
    final result = await _repository.signIn(credentials);
    if (isClosed) return;
    emit(switch (result) {
      Success() => const AuthSignedIn(),
      Failed(:final failure) => AuthSignedOut(message: failure.message),
    });
  }

  Future<void> signOut() async {
    await _repository.signOut();
    if (!isClosed) emit(const AuthSignedOut());
  }

  @override
  Future<void> close() async {
    await _expirations.cancel();
    return super.close();
  }
}
