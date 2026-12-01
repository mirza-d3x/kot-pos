import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';

class KotLayout {
  const KotLayout();

  static const _quantityColumn = 4;

  List<TicketRow> compose(KotTicket ticket, PaperWidth paperWidth) {
    final width = paperWidth.charactersPerLine;
    final divider = TicketRow('-' * width);
    final totalPieces = ticket.items.fold(
      0,
      (total, item) => total + item.quantity,
    );

    return [
      const TicketRow(
        'KITCHEN ORDER',
        alignment: TicketAlignment.center,
        isBold: true,
        isLarge: true,
      ),
      TicketRow('Order: ${ticket.reference}'),
      TicketRow('Date: ${_formatDate(ticket.createdAt)}'),
      divider,
      const TicketRow('QTY ITEM', isBold: true),
      for (final item in ticket.items) ..._itemRows(item, width),
      divider,
      TicketRow('Total items: $totalPieces', isBold: true),
    ];
  }

  Iterable<TicketRow> _itemRows(KotItem item, int width) sync* {
    final textWidth = width - _quantityColumn;
    final quantity = '${item.quantity}'.padLeft(_quantityColumn - 1);
    final nameLines = _wrap(item.name, textWidth);

    for (var index = 0; index < nameLines.length; index++) {
      final prefix = index == 0 ? '$quantity ' : ' ' * _quantityColumn;
      yield TicketRow('$prefix${nameLines[index]}');
    }
    for (final note in item.notes) {
      for (final line in _wrap('+ $note', textWidth)) {
        yield TicketRow('${' ' * _quantityColumn}$line');
      }
    }
  }

  List<String> _wrap(String text, int width) {
    final lines = <String>[];
    var line = '';

    for (var word in text.trim().split(RegExp(r'\s+'))) {
      if (line.isNotEmpty && line.length + word.length + 1 > width) {
        lines.add(line);
        line = '';
      }
      while (word.length > width) {
        lines.add(word.substring(0, width));
        word = word.substring(width);
      }
      line = line.isEmpty ? word : '$line $word';
    }
    return [...lines, line];
  }

  String _formatDate(DateTime time) {
    String twoDigits(int value) => '$value'.padLeft(2, '0');

    return '${twoDigits(time.day)}-${twoDigits(time.month)}-${time.year} '
        '${twoDigits(time.hour)}:${twoDigits(time.minute)}';
  }
}
