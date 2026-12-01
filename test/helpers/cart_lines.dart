import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';

CartLine cartLine({int productId = 1, int quantity = 1, int fils = 1000}) {
  return CartLine(
    productId: productId,
    vatId: 1,
    name: 'Tea',
    price: Money.fils(fils),
    vatPercent: 10,
    quantity: quantity,
  );
}
