import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';

part 'line_editor_state.dart';

class LineEditorCubit extends Cubit<LineEditorState> {
  LineEditorCubit(CartLine line)
    : super(
        LineEditorState(
          line: line,
          quantity: line.quantity,
          priceText: line.price.isZero ? '' : line.price.format(),
        ),
      );

  void increaseQuantity() {
    emit(state.copyWith(quantity: state.quantity + 1));
  }

  void decreaseQuantity() {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }

  void changePrice(String text) => emit(state.copyWith(priceText: text));
}
