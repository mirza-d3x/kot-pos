import 'package:equatable/equatable.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';

class Cart extends Equatable {
  const Cart([this.lines = const []]);

  static const maxQuantity = 999;

  final List<CartLine> lines;

  bool get isEmpty => lines.isEmpty;

  int get totalQuantity =>
      lines.fold(0, (total, line) => total + line.quantity);

  Money get amount => _sum((line) => line.amount);

  Money get vatAmount => _sum((line) => line.vatAmount);

  Money get netAmount => _sum((line) => line.netAmount);

  int quantityOf(int productId) {
    return lines
        .where((line) => line.productId == productId)
        .fold(0, (total, line) => total + line.quantity);
  }

  Cart add(CartLine added) {
    final index = lines.indexWhere((line) => line.productId == added.productId);
    if (index == -1) return Cart([...lines, _capped(added)]);

    final merged = added.copyWith(
      quantity: lines[index].quantity + added.quantity,
    );
    return replace(merged);
  }

  Cart insert(int index, CartLine line) {
    if (quantityOf(line.productId) > 0) return this;
    return Cart([...lines]..insert(index.clamp(0, lines.length), line));
  }

  Cart replace(CartLine edited) {
    return Cart([
      for (final line in lines)
        line.productId == edited.productId ? _capped(edited) : line,
    ]);
  }

  Cart setQuantity(int productId, int quantity) {
    return Cart([
      for (final line in lines)
        if (line.productId != productId)
          line
        else if (quantity > 0)
          _capped(line.copyWith(quantity: quantity)),
    ]);
  }

  CartLine _capped(CartLine line) {
    if (line.quantity <= maxQuantity) return line;
    return line.copyWith(quantity: maxQuantity);
  }

  Money _sum(Money Function(CartLine line) valueOf) {
    return lines.fold(Money.zero, (total, line) => total + valueOf(line));
  }

  @override
  List<Object?> get props => [lines];
}
