import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/cart/domain/repositories/cart_repository.dart';

class CartCubit extends Cubit<Cart> {
  CartCubit(this._repository) : super(const Cart());

  final CartRepository _repository;

  Future<void> restore() async {
    final saved = await _repository.load();
    if (!isClosed) emit(saved);
  }

  Future<void> add(CartLine line) => _apply(state.add(line));

  Future<void> replace(CartLine line) => _apply(state.replace(line));

  Future<void> setQuantity(int productId, int quantity) {
    return _apply(state.setQuantity(productId, quantity));
  }

  Future<void> restoreLine(int index, CartLine line) {
    return _apply(state.insert(index, line));
  }

  Future<void> clear() => _apply(const Cart());

  Future<void> _apply(Cart cart) {
    emit(cart);
    return _repository.save(cart);
  }
}
