import 'package:equatable/equatable.dart';

class OrderReceipt extends Equatable {
  const OrderReceipt({required this.message, this.reference});

  final String message;
  final String? reference;

  @override
  List<Object?> get props => [message, reference];
}
