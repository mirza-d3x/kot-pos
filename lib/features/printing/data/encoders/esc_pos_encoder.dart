import 'dart:typed_data';

import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';

class EscPosEncoder {
  const EscPosEncoder();

  static const _escape = 0x1B;
  static const _groupSeparator = 0x1D;
  static const _lineFeed = 0x0A;
  static const _initialise = [_escape, 0x40];
  static const _feedThreeLines = [_escape, 0x64, 3];
  static const _partialCut = [_groupSeparator, 0x56, 0x42, 0];

  Uint8List encode(List<TicketRow> rows) {
    return Uint8List.fromList([
      ..._initialise,
      for (final row in rows) ..._encodeRow(row),
      ..._feedThreeLines,
      ..._partialCut,
    ]);
  }

  List<int> _encodeRow(TicketRow row) {
    return [
      _escape,
      0x61,
      row.alignment == TicketAlignment.center ? 1 : 0,
      _escape,
      0x45,
      row.isBold ? 1 : 0,
      _groupSeparator,
      0x21,
      row.isLarge ? 0x11 : 0x00,
      ...row.text.runes.map(_toPrintable),
      _lineFeed,
    ];
  }

  int _toPrintable(int rune) {
    final isPrintableAscii = rune >= 0x20 && rune <= 0x7E;
    return isPrintableAscii ? rune : '?'.codeUnitAt(0);
  }
}
