import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/domain/usecases/submit_order.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit(this._submitOrder) : super(const OrderIdle());

  final SubmitOrder _submitOrder;

  Future<void> submit(Cart cart) async {
    if (state is OrderSubmitting || cart.isEmpty) return;

    emit(const OrderSubmitting());
    final result = await _submitOrder(cart);
    if (isClosed) return;
    emit(switch (result) {
      Success(:final value) => OrderAccepted(
        message: value.message,
        ticket: value.ticket,
      ),
      Failed(:final failure) => OrderRejected(failure.message),
    });
  }
}
