import 'package:equatable/equatable.dart';

class LoginCredentials extends Equatable {
  const LoginCredentials({
    required this.branchId,
    required this.counterId,
    required this.seriesId,
    required this.password,
  });

  final int branchId;
  final int counterId;
  final int seriesId;
  final String password;

  @override
  List<Object?> get props => [branchId, counterId, seriesId, password];
}
