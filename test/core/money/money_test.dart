import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/money/money.dart';

void main() {
  group('Money', () {
    test('converts dinars to whole fils', () {
      expect(Money.fromDinars(1.1).fils, 1100);
    });

    test('adds without floating point drift', () {
      final total = Money.fromDinars(0.1) + Money.fromDinars(0.2);

      expect(total, Money.fromDinars(0.3));
    });

    test('multiplies by a quantity', () {
      expect(const Money.fils(1250) * 3, const Money.fils(3750));
    });

    test('rounds a percentage half up to the nearest fils', () {
      expect(const Money.fils(1005).percentage(10), const Money.fils(101));
    });

    test('formats with three decimals', () {
      expect(const Money.fils(1100).format(), '1.100');
    });

    test('parses typed prices with up to three decimals', () {
      expect(Money.tryParse('2.5'), const Money.fils(2500));
      expect(Money.tryParse(' 0.005 '), const Money.fils(5));
      expect(Money.tryParse('7'), const Money.fils(7000));
    });

    test('rejects text that is not a valid price', () {
      for (final input in ['', 'abc', '-1', '1.2345', '1.2.3', '.']) {
        expect(Money.tryParse(input), isNull, reason: 'input "$input"');
      }
    });
  });

  test('knows when it is zero', () {
    expect(Money.zero.isZero, isTrue);
    expect(const Money.fils(1).isZero, isFalse);
  });
}
