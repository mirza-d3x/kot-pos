import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';
import 'package:kot_pos/features/order/domain/repositories/order_repository.dart';

class FakeOrderRepository implements OrderRepository {
  FakeOrderRepository(this._result);

  final Result<OrderReceipt> _result;
  int submissions = 0;

  @override
  Future<Result<OrderReceipt>> submit(Cart cart, DateTime placedAt) async {
    submissions++;
    return _result;
  }
}
