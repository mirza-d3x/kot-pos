import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

Product product({int id = 1, int fils = 1000}) {
  return Product(
    id: id,
    name: 'Tea',
    price: Money.fils(fils),
    vatId: 1,
    vatPercent: 10,
  );
}
