import 'package:equatable/equatable.dart';

class KotTicket extends Equatable {
  const KotTicket({
    required this.reference,
    required this.createdAt,
    required this.items,
  });

  final String reference;
  final DateTime createdAt;
  final List<KotItem> items;

  @override
  List<Object?> get props => [reference, createdAt, items];
}

class KotItem extends Equatable {
  const KotItem({
    required this.name,
    required this.quantity,
    this.notes = const [],
  });

  final String name;
  final int quantity;
  final List<String> notes;

  @override
  List<Object?> get props => [name, quantity, notes];
}
