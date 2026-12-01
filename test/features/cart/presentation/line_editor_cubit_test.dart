import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/presentation/cubit/line_editor_cubit.dart';

import '../../../helpers/cart_lines.dart';

void main() {
  LineEditorCubit editorFor({int fils = 1000}) {
    return LineEditorCubit(cartLine(fils: fils));
  }

  test('starts from the line being edited', () {
    final editor = editorFor();

    expect(editor.state.quantity, 1);
    expect(editor.state.editedLine, cartLine());
  });

  test('applies the new quantity and price', () {
    final editor = editorFor()
      ..increaseQuantity()
      ..changePrice('2.500');

    expect(editor.state.editedLine, cartLine(quantity: 2, fils: 2500));
    expect(editor.state.editedLine?.netAmount, const Money.fils(5500));
  });

  test('never goes below one piece', () {
    final editor = editorFor()..decreaseQuantity();

    expect(editor.state.quantity, 1);
  });

  test('cannot be saved with an invalid or zero price', () {
    for (final text in ['', 'abc', '0']) {
      final editor = editorFor()..changePrice(text);

      expect(editor.state.editedLine, isNull, reason: 'price "$text"');
    }
  });

  test('asks for a price when the product has none', () {
    expect(editorFor(fils: 0).state.editedLine, isNull);
  });
}
