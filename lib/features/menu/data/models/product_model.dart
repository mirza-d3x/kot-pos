import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/menu/data/models/json_text.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

abstract final class ProductModel {
  static Product fromJson(Object? json) {
    if (json
        case {
              'productId': final int id,
              'productName': final String name,
              'price': final num price,
              'vatId': final int vatId,
              'vatValue': final num vatPercent,
            } &&
            final Map<Object?, Object?> fields) {
      return Product(
        id: id,
        name: name.trim(),
        price: Money.fromDinars(price),
        vatId: vatId,
        vatPercent: vatPercent.toDouble(),
        arabicName: textOf(fields['arabicName']),
        colorCode: textOf(fields['colorCode']),
        imageUrl: optionalTextOf(fields['imageUrl']),
        isLocked: fields['isLocked'] == true,
      );
    }
    throw FormatException('Unreadable product', json);
  }
}
