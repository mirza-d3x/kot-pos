import 'package:equatable/equatable.dart';

enum TicketAlignment { left, center }

class TicketRow extends Equatable {
  const TicketRow(
    this.text, {
    this.alignment = TicketAlignment.left,
    this.isBold = false,
    this.isLarge = false,
  });

  final String text;
  final TicketAlignment alignment;
  final bool isBold;
  final bool isLarge;

  @override
  List<Object?> get props => [text, alignment, isBold, isLarge];
}
