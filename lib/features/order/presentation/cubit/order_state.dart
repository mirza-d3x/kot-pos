part of 'order_cubit.dart';

sealed class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object?> get props => [];
}

final class OrderIdle extends OrderState {
  const OrderIdle();
}

final class OrderSubmitting extends OrderState {
  const OrderSubmitting();
}

final class OrderAccepted extends OrderState {
  const OrderAccepted({required this.message, required this.ticket});

  final String message;
  final KotTicket ticket;

  @override
  List<Object?> get props => [message, ticket];
}

final class OrderRejected extends OrderState {
  const OrderRejected(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
