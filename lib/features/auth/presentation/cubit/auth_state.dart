part of 'auth_cubit.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthSignedOut extends AuthState {
  const AuthSignedOut({this.message});

  final String? message;

  @override
  List<Object?> get props => [message];
}

final class AuthSigningIn extends AuthState {
  const AuthSigningIn();
}

final class AuthSignedIn extends AuthState {
  const AuthSignedIn();
}
