import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';

import '../../../helpers/fake_printer_repository.dart';

void main() {
  const printer = PrinterDevice(id: '00:11:22', name: 'Kitchen');
  final ticket = KotTicket(
    reference: '7',
    createdAt: DateTime(2026, 12, 2),
    items: const [KotItem(name: 'Tea', quantity: 1)],
  );

  test('returns the preview when no printer is selected', () async {
    final repository = FakePrinterRepository();

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<PrinterMissing>());
    expect(outcome.preview, contains('  1 Tea'));
    expect(repository.printedRows, isEmpty);
  });

  test('sends the ticket to the selected printer', () async {
    final repository = FakePrinterRepository(
      settings: const PrinterSettings(device: printer),
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<TicketPrinted>());
    expect(repository.printedRows.single.first.text, 'KITCHEN ORDER');
  });

  test('reports why printing failed and keeps the preview', () async {
    final repository = FakePrinterRepository(
      settings: const PrinterSettings(device: printer),
      printResult: const Failed(PrinterFailure('Printer is off')),
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<PrintingFailed>());
    expect((outcome as PrintingFailed).failure.message, 'Printer is off');
    expect(outcome.preview, contains('Order: 7'));
  });

  PrinterDevice found(String id, PrinterKind kind) {
    return PrinterDevice(id: id, name: id, kind: kind);
  }

  test('uses the only connected printer and remembers it', () async {
    final only = found('A', PrinterKind.printer);
    final repository = FakePrinterRepository(
      printers: [found('B', PrinterKind.unidentified), only],
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<TicketPrinted>());
    expect(repository.settings.device, only);
    expect(repository.printedRows, hasLength(1));
  });

  test('leaves the choice to the user when there are two printers', () async {
    final repository = FakePrinterRepository(
      printers: [
        found('A', PrinterKind.printer),
        found('B', PrinterKind.printer),
      ],
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<PrinterMissing>());
    expect(repository.settings.device, isNull);
  });

  test('never guesses a device that does not say it is a printer', () async {
    final repository = FakePrinterRepository(
      printers: [found('A', PrinterKind.unidentified)],
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<PrinterMissing>());
    expect(repository.printedRows, isEmpty);
  });

  test('chooses nothing after the user disconnected', () async {
    final repository = FakePrinterRepository(
      settings: const PrinterSettings(allowsAutomaticChoice: false),
      printers: [found('A', PrinterKind.printer)],
    );

    final outcome = await PrintKot(repository)(ticket);

    expect(outcome, isA<PrinterMissing>());
    expect(repository.settings.device, isNull);
  });

  test('keeps the paper width when it remembers a printer', () async {
    final repository = FakePrinterRepository(
      settings: const PrinterSettings(paperWidth: PaperWidth.mm58),
      printers: [found('A', PrinterKind.printer)],
    );

    await PrintKot(repository)(ticket);

    expect(repository.settings.paperWidth, PaperWidth.mm58);
  });
}
