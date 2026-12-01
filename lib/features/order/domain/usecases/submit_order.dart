import 'package:equatable/equatable.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';
import 'package:kot_pos/features/order/domain/repositories/order_repository.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';

class SubmittedOrder extends Equatable {
  const SubmittedOrder({required this.message, required this.ticket});

  final String message;
  final KotTicket ticket;

  @override
  List<Object?> get props => [message, ticket];
}

class SubmitOrder {
  const SubmitOrder(this._repository, {this._clock = DateTime.now});

  final OrderRepository _repository;
  final DateTime Function() _clock;

  Future<Result<SubmittedOrder>> call(Cart cart) async {
    final placedAt = _clock();

    return switch (await _repository.submit(cart, placedAt)) {
      Success(:final value) => Success(
        SubmittedOrder(
          message: value.message,
          ticket: _ticketFor(cart, value, placedAt),
        ),
      ),
      Failed(:final failure) => Failed(failure),
    };
  }

  KotTicket _ticketFor(Cart cart, OrderReceipt receipt, DateTime placedAt) {
    return KotTicket(
      reference: receipt.reference ?? _timeReference(placedAt),
      createdAt: placedAt,
      items: [
        for (final line in cart.lines)
          KotItem(name: line.name, quantity: line.quantity),
      ],
    );
  }

  String _timeReference(DateTime time) {
    return [
      time.hour,
      time.minute,
      time.second,
    ].map((part) => '$part'.padLeft(2, '0')).join();
  }
}
