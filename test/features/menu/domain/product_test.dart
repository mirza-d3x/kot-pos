import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/products.dart';

void main() {
  test('needs a price when the server sends none', () {
    expect(product(fils: 0).needsPrice, isTrue);
  });

  test('does not need a price when the server sends one', () {
    expect(product(fils: 1).needsPrice, isFalse);
  });
}
