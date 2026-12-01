import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';
import 'package:kot_pos/features/printing/domain/services/kot_layout.dart';

void main() {
  const layout = KotLayout();

  KotTicket ticketWith(List<KotItem> items) {
    return KotTicket(
      reference: '105',
      createdAt: DateTime(2026, 12, 2, 9, 5),
      items: items,
    );
  }

  List<String> textOf(List<TicketRow> rows) {
    return [for (final row in rows) row.text];
  }

  test('prints a large centred title with the order reference and time', () {
    final rows = layout.compose(ticketWith(const []), PaperWidth.mm58);

    expect(rows.first.text, 'KITCHEN ORDER');
    expect(rows.first.alignment, TicketAlignment.center);
    expect(rows.first.isLarge, isTrue);
    expect(textOf(rows), contains('Order: 105'));
    expect(textOf(rows), contains('Date: 02-12-2026 09:05'));
  });

  test('puts the quantity before each item name', () {
    final rows = layout.compose(
      ticketWith(const [KotItem(name: 'Karak Tea', quantity: 2)]),
      PaperWidth.mm58,
    );

    expect(textOf(rows), contains('  2 Karak Tea'));
  });

  test('wraps long names under the name column', () {
    final rows = layout.compose(
      ticketWith(const [
        KotItem(
          name: 'Grilled Chicken Shawarma With Extra Garlic',
          quantity: 1,
        ),
      ]),
      PaperWidth.mm58,
    );

    expect(
      textOf(rows),
      containsAllInOrder([
        '  1 Grilled Chicken Shawarma',
        '    With Extra Garlic',
      ]),
    );
  });

  test('splits a single word that is wider than the paper', () {
    final rows = layout.compose(
      ticketWith([KotItem(name: 'A' * 40, quantity: 1)]),
      PaperWidth.mm58,
    );

    expect(
      textOf(rows),
      containsAllInOrder(['  1 ${'A' * 28}', '    ${'A' * 12}']),
    );
  });

  test('lists item notes below the item', () {
    final rows = layout.compose(
      ticketWith(const [
        KotItem(name: 'Burger', quantity: 1, notes: ['No onion']),
      ]),
      PaperWidth.mm58,
    );

    expect(textOf(rows), containsAllInOrder(['  1 Burger', '    + No onion']));
  });

  test('counts all pieces at the bottom', () {
    final rows = layout.compose(
      ticketWith(const [
        KotItem(name: 'Tea', quantity: 2),
        KotItem(name: 'Bun', quantity: 3),
      ]),
      PaperWidth.mm58,
    );

    expect(textOf(rows).last, 'Total items: 5');
  });

  test('never exceeds the paper width', () {
    for (final width in PaperWidth.values) {
      final rows = layout.compose(
        ticketWith([KotItem(name: 'Very long dish name ' * 6, quantity: 12)]),
        width,
      );

      for (final row in rows.where((row) => !row.isLarge)) {
        expect(row.text.length, lessThanOrEqualTo(width.charactersPerLine));
      }
    }
  });
}
