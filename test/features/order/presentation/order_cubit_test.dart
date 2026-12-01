import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';
import 'package:kot_pos/features/order/domain/usecases/submit_order.dart';
import 'package:kot_pos/features/order/presentation/cubit/order_cubit.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';

import '../../../helpers/cart_lines.dart';
import '../../../helpers/fake_order_repository.dart';

void main() {
  final cart = const Cart().add(cartLine(quantity: 2));
  final now = DateTime(2026, 12, 2, 10);
  const receipt = OrderReceipt(message: 'Saved', reference: '42');
  final ticket = KotTicket(
    reference: '42',
    createdAt: now,
    items: const [KotItem(name: 'Tea', quantity: 2)],
  );
  late FakeOrderRepository repository;

  OrderCubit build() {
    return OrderCubit(SubmitOrder(repository, clock: () => now));
  }

  setUp(() => repository = FakeOrderRepository(const Success(receipt)));

  blocTest<OrderCubit, OrderState>(
    'reports the server reply with a kitchen ticket',
    build: build,
    act: (cubit) => cubit.submit(cart),
    expect: () => [
      const OrderSubmitting(),
      OrderAccepted(message: 'Saved', ticket: ticket),
    ],
  );

  blocTest<OrderCubit, OrderState>(
    'reports why the order was not accepted',
    setUp: () => repository = FakeOrderRepository(
      const Failed(ServerFailure('Day closed')),
    ),
    build: build,
    act: (cubit) => cubit.submit(cart),
    expect: () => const [OrderSubmitting(), OrderRejected('Day closed')],
  );

  blocTest<OrderCubit, OrderState>(
    'sends one order when the button is tapped twice',
    build: build,
    act: (cubit) => Future.wait([cubit.submit(cart), cubit.submit(cart)]),
    verify: (_) => expect(repository.submissions, 1),
  );

  blocTest<OrderCubit, OrderState>(
    'ignores an empty cart',
    build: build,
    act: (cubit) => cubit.submit(const Cart()),
    expect: () => const <OrderState>[],
    verify: (_) => expect(repository.submissions, 0),
  );
}
