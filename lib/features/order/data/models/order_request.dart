import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/order/data/models/order_defaults.dart';

class OrderRequest {
  const OrderRequest({required this.cart, required this.placedAt});

  final Cart cart;
  final DateTime placedAt;

  Map<String, Object?> toJson() {
    return {
      ...OrderDefaults.header,
      'voucherDate': _voucherDate,
      'comingTime': _comingTime,
      'vatExclAmount': cart.amount.dinars,
      'vatAmount': cart.vatAmount.dinars,
      'netAmount': cart.netAmount.dinars,
      'details': [
        for (final (index, line) in cart.lines.indexed)
          _detail(line, mapId: index + 1),
      ],
      'modifiers': <Object?>[],
    };
  }

  static const _bahrainOffset = Duration(hours: 3);

  String get _voucherDate {
    final bahrainTime = placedAt.toUtc().add(_bahrainOffset);
    return bahrainTime.toIso8601String().substring(0, 'yyyy-MM-dd'.length);
  }

  String get _comingTime {
    return DateTime.fromMillisecondsSinceEpoch(
      placedAt.millisecondsSinceEpoch,
      isUtc: true,
    ).toIso8601String();
  }

  Map<String, Object?> _detail(CartLine line, {required int mapId}) {
    return {
      ...OrderDefaults.detail,
      'productId': line.productId,
      'qty': line.quantity,
      'price': line.price.dinars,
      'vatId': line.vatId,
      'vatAmount': line.vatAmount.dinars,
      'netAmount': line.netAmount.dinars,
      'mapId': mapId,
    };
  }
}
