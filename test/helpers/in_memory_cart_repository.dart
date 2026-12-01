import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/domain/repositories/cart_repository.dart';

class InMemoryCartRepository implements CartRepository {
  Cart saved = const Cart();

  @override
  Future<Cart> load() async => saved;

  @override
  Future<void> save(Cart cart) async => saved = cart;
}
