import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';

import '../../../helpers/cart_lines.dart';

void main() {
  late AppDatabase database;
  late CartRepositoryImpl repository;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    repository = CartRepositoryImpl(database);
  });

  tearDown(() => database.close());

  test('starts with an empty cart', () async {
    expect(await repository.load(), const Cart());
  });

  test('restores the cart in the order lines were added', () async {
    final cart = const Cart()
        .add(cartLine(productId: 9, fils: 1250, quantity: 2))
        .add(cartLine(productId: 2));

    await repository.save(cart);

    expect(await repository.load(), cart);
  });

  test('replaces the previously saved lines', () async {
    await repository.save(const Cart().add(cartLine(productId: 1)));

    await repository.save(const Cart().add(cartLine(productId: 2)));

    final saved = await repository.load();
    expect(saved.lines.single.productId, 2);
  });
}
