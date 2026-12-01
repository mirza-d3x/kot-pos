import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/printing/data/encoders/esc_pos_encoder.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';

void main() {
  const encoder = EscPosEncoder();

  const initialise = [0x1B, 0x40];
  const feedAndCut = [0x1B, 0x64, 3, 0x1D, 0x56, 0x42, 0];

  test('initialises the printer, writes the row, then feeds and cuts', () {
    final bytes = encoder.encode(const [TicketRow('Hi')]);

    expect(bytes, [
      ...initialise,
      0x1B,
      0x61,
      0,
      0x1B,
      0x45,
      0,
      0x1D,
      0x21,
      0x00,
      ...'Hi'.codeUnits,
      0x0A,
      ...feedAndCut,
    ]);
  });

  test('applies centre alignment, bold and double size', () {
    final bytes = encoder.encode(const [
      TicketRow(
        'T',
        alignment: TicketAlignment.center,
        isBold: true,
        isLarge: true,
      ),
    ]);

    expect(bytes.sublist(initialise.length, initialise.length + 9), [
      0x1B,
      0x61,
      1,
      0x1B,
      0x45,
      1,
      0x1D,
      0x21,
      0x11,
    ]);
  });

  test('replaces characters the printer code page cannot show', () {
    final bytes = encoder.encode(const [TicketRow('Café ☕')]);

    final text = String.fromCharCodes(
      bytes.sublist(
        initialise.length + 9,
        bytes.length - feedAndCut.length - 1,
      ),
    );
    expect(text, 'Caf? ?');
  });
}
