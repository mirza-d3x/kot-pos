import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';

abstract interface class OrderRepository {
  Future<Result<OrderReceipt>> submit(Cart cart, DateTime placedAt);
}
