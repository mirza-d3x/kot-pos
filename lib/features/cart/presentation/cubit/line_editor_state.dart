part of 'line_editor_cubit.dart';

class LineEditorState extends Equatable {
  const LineEditorState({
    required this.line,
    required this.quantity,
    required this.priceText,
  });

  final CartLine line;
  final int quantity;
  final String priceText;

  CartLine? get editedLine {
    final price = Money.tryParse(priceText);
    if (price == null || price.isZero) return null;
    return line.copyWith(price: price, quantity: quantity);
  }

  LineEditorState copyWith({int? quantity, String? priceText}) {
    return LineEditorState(
      line: line,
      quantity: quantity ?? this.quantity,
      priceText: priceText ?? this.priceText,
    );
  }

  @override
  List<Object?> get props => [line, quantity, priceText];
}
