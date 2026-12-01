import 'package:equatable/equatable.dart';
import 'package:kot_pos/core/money/money.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.vatId,
    required this.vatPercent,
    this.arabicName = '',
    this.colorCode = '',
    this.imageUrl,
    this.isLocked = false,
  });

  final int id;
  final String name;
  final Money price;
  final int vatId;
  final double vatPercent;
  final String arabicName;
  final String colorCode;
  final String? imageUrl;
  final bool isLocked;

  bool get needsPrice => price.isZero;

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    vatId,
    vatPercent,
    arabicName,
    colorCode,
    imageUrl,
    isLocked,
  ];
}
