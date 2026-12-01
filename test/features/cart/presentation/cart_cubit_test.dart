import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';

import '../../../helpers/cart_lines.dart';
import '../../../helpers/in_memory_cart_repository.dart';

void main() {
  late InMemoryCartRepository repository;

  setUp(() => repository = InMemoryCartRepository());

  blocTest<CartCubit, Cart>(
    'restores the saved cart',
    setUp: () => repository.saved = const Cart().add(cartLine()),
    build: () => CartCubit(repository),
    act: (cubit) => cubit.restore(),
    expect: () => [const Cart().add(cartLine())],
  );

  blocTest<CartCubit, Cart>(
    'saves every change',
    build: () => CartCubit(repository),
    act: (cubit) => cubit.add(cartLine(quantity: 2)),
    verify: (_) => expect(repository.saved.totalQuantity, 2),
  );

  blocTest<CartCubit, Cart>(
    'empties the cart and its saved copy',
    build: () => CartCubit(repository),
    act: (cubit) async {
      await cubit.add(cartLine());
      await cubit.clear();
    },
    verify: (cubit) {
      expect(cubit.state.isEmpty, isTrue);
      expect(repository.saved.isEmpty, isTrue);
    },
  );
}
