import 'package:equatable/equatable.dart';
import 'package:kot_pos/core/money/money.dart';

class CartLine extends Equatable {
  const CartLine({
    required this.productId,
    required this.vatId,
    required this.name,
    required this.price,
    required this.vatPercent,
    required this.quantity,
  });

  final int productId;
  final int vatId;
  final String name;
  final Money price;
  final double vatPercent;
  final int quantity;

  Money get amount => price * quantity;

  Money get vatAmount => amount.percentage(vatPercent);

  Money get netAmount => amount + vatAmount;

  CartLine copyWith({Money? price, int? quantity}) {
    return CartLine(
      productId: productId,
      vatId: vatId,
      name: name,
      price: price ?? this.price,
      vatPercent: vatPercent,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [
    productId,
    vatId,
    name,
    price,
    vatPercent,
    quantity,
  ];
}
