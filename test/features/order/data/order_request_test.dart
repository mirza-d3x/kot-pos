import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/data/models/order_request.dart';

import '../../../helpers/cart_lines.dart';

void main() {
  final placedAt = DateTime.utc(2026, 11, 30, 16, 21, 28, 674, 999);

  test('matches the request body in the API document', () {
    final cart = const Cart().add(cartLine(fils: 1000));

    final body = OrderRequest(cart: cart, placedAt: placedAt).toJson();

    expect(body, {
      'voucherDate': '2026-11-30',
      'customerId': 1,
      'employeeId': 1,
      'dayId': 1,
      'shiftId': 1,
      'discAmount': 0,
      'discPer': 0,
      'serviceCharge': 0,
      'levy': 0,
      'vatExclAmount': 1.0,
      'vatAmount': 0.1,
      'netAmount': 1.1,
      'orderTypeId': 2,
      'sectionId': 0,
      'tableId': 0,
      'guestNo': 0,
      'vehicleCustomerName': '',
      'vehicleNo': '',
      'addressId': 0,
      'missedCall': false,
      'contactNo': '',
      'note': '',
      'change': '',
      'isComing': false,
      'comingTime': '2026-11-30T16:21:28.674Z',
      'providerNo': '',
      'deliveryCharge': 0,
      'details': [
        {
          'productId': 1,
          'unitId': 1,
          'qty': 1,
          'price': 1.0,
          'discPer': 0,
          'discAmount': 0,
          'serviceCharge': 0,
          'levy': 0,
          'vatId': 1,
          'vatAmount': 0.1,
          'netAmount': 1.1,
          'mapId': 1,
          'complimentaryStatus': false,
        },
      ],
      'modifiers': <Object?>[],
    });
  });

  test('numbers each detail line with its own map id', () {
    final cart = const Cart()
        .add(cartLine(productId: 8))
        .add(cartLine(productId: 3));

    final body = OrderRequest(cart: cart, placedAt: placedAt).toJson();
    final details = body['details']! as List<Object?>;

    expect(
      [
        for (final detail in details)
          (detail! as Map<String, Object?>)['mapId'],
      ],
      [1, 2],
    );
  });

  test('sends one detail for every cart line', () {
    final cart = const Cart()
        .add(cartLine(productId: 1, quantity: 2))
        .add(cartLine(productId: 2, fils: 250));

    final body = OrderRequest(cart: cart, placedAt: placedAt).toJson();
    final details = body['details']! as List<Object?>;

    expect(details, hasLength(2));
    expect(body['netAmount'], 2.475);
  });

  test('dates the order by the Bahrain day, not the phone time zone', () {
    final body = OrderRequest(
      cart: Cart([cartLine()]),
      placedAt: DateTime.utc(2026, 11, 30, 22, 30),
    ).toJson();

    expect(body['voucherDate'], '2026-12-01');
  });
}
