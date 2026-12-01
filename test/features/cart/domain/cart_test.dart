import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';

import '../../../helpers/cart_lines.dart';

void main() {
  test('is empty with zero totals', () {
    const cart = Cart();

    expect(cart.isEmpty, isTrue);
    expect(cart.netAmount, Money.zero);
  });

  test('adds VAT on top of the price', () {
    final cart = const Cart().add(cartLine(fils: 1000));

    expect(cart.amount, const Money.fils(1000));
    expect(cart.vatAmount, const Money.fils(100));
    expect(cart.netAmount, const Money.fils(1100));
  });

  test('rounds VAT per line so the lines always match the total', () {
    final cart = const Cart()
        .add(cartLine(productId: 1, fils: 1005))
        .add(cartLine(productId: 2, fils: 1005));

    expect(cart.vatAmount, const Money.fils(202));
    expect(cart.netAmount, const Money.fils(2212));
  });

  test('merges the same product, keeping the newest price', () {
    final cart = const Cart()
        .add(cartLine(fils: 1000, quantity: 1))
        .add(cartLine(fils: 1500, quantity: 2));

    expect(cart.lines.single.quantity, 3);
    expect(cart.lines.single.price, const Money.fils(1500));
    expect(cart.totalQuantity, 3);
  });

  test('reports how many of a product are in the cart', () {
    final cart = const Cart().add(cartLine(productId: 4, quantity: 2));

    expect(cart.quantityOf(4), 2);
    expect(cart.quantityOf(5), 0);
  });

  test('changes the quantity of one line only', () {
    final cart = const Cart()
        .add(cartLine(productId: 1))
        .add(cartLine(productId: 2))
        .setQuantity(1, 4);

    expect([for (final line in cart.lines) line.quantity], [4, 1]);
  });

  test('removes a line when its quantity reaches zero', () {
    final cart = const Cart().add(cartLine()).setQuantity(1, 0);

    expect(cart.isEmpty, isTrue);
  });

  test('replaces an edited line without moving it', () {
    final cart = const Cart()
        .add(cartLine(productId: 1))
        .add(cartLine(productId: 2))
        .replace(cartLine(productId: 1, fils: 750, quantity: 3));

    expect(cart.lines.first.price, const Money.fils(750));
    expect(cart.lines.first.quantity, 3);
    expect(cart.lines.last.productId, 2);
  });

  test('puts a removed line back where it was', () {
    final first = cartLine(productId: 1);
    final cart = const Cart().add(first).add(cartLine(productId: 2));

    final restored = cart.setQuantity(1, 0).insert(0, first);

    expect(restored, cart);
  });

  test('does not duplicate a line that was added again', () {
    final cart = const Cart().add(cartLine(quantity: 3));

    expect(cart.insert(0, cartLine()), cart);
  });

  test('never holds more than the largest quantity of one product', () {
    final cart = const Cart()
        .add(cartLine(quantity: Cart.maxQuantity))
        .add(cartLine(quantity: 5));

    expect(cart.quantityOf(1), Cart.maxQuantity);
  });

  test('caps a quantity that is set directly', () {
    final cart = const Cart().add(cartLine()).setQuantity(1, 100000);

    expect(cart.quantityOf(1), Cart.maxQuantity);
  });

  test('caps a first line added with too many', () {
    final cart = const Cart().add(cartLine(quantity: 5000));

    expect(cart.quantityOf(1), Cart.maxQuantity);
  });
}
