import 'package:equatable/equatable.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkFailure extends Failure {
  const NetworkFailure()
    : super('Cannot reach the server. Check your connection.');
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure() : super('The server took too long to reply.');
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([
    super.message = 'Sign in failed or your session expired.',
  ]);
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

final class UnconfirmedOrderFailure extends Failure {
  const UnconfirmedOrderFailure()
    : super(
        'No reply from the server. The order may have reached the kitchen, '
        'so check before sending it again.',
      );
}

final class PrinterFailure extends Failure {
  const PrinterFailure(super.message);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure() : super('Something went wrong. Please try again.');
}
