import 'package:equatable/equatable.dart';

class Money extends Equatable {
  const Money.fils(this.fils);

  Money.fromDinars(num dinars) : fils = (dinars * filsPerDinar).round();

  static const filsPerDinar = 1000;
  static const zero = Money.fils(0);

  static final _pricePattern = RegExp(r'^(\d{1,7})(?:\.(\d{0,3}))?$');

  final int fils;

  static Money? tryParse(String input) {
    final match = _pricePattern.firstMatch(input.trim());
    if (match == null) return null;
    final wholeDinars = int.parse(match[1]!);
    final remainingFils = int.parse((match[2] ?? '').padRight(3, '0'));
    return Money.fils(wholeDinars * filsPerDinar + remainingFils);
  }

  bool get isZero => fils == 0;

  double get dinars => fils / filsPerDinar;

  Money operator +(Money other) => Money.fils(fils + other.fils);

  Money operator *(int quantity) => Money.fils(fils * quantity);

  Money percentage(num percent) => Money.fils((fils * percent / 100).round());

  String format() => dinars.toStringAsFixed(3);

  @override
  List<Object?> get props => [fils];
}
