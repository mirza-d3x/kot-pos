import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';
import 'package:kot_pos/features/printing/domain/services/kot_layout.dart';

sealed class PrintOutcome {
  const PrintOutcome(this.preview);

  final String preview;
}

final class TicketPrinted extends PrintOutcome {
  const TicketPrinted(super.preview);
}

sealed class PrintProblem extends PrintOutcome {
  const PrintProblem(super.preview);
}

final class PrinterMissing extends PrintProblem {
  const PrinterMissing(super.preview);
}

final class PrintingFailed extends PrintProblem {
  const PrintingFailed(super.preview, this.failure);

  final Failure failure;
}

class PrintKot {
  const PrintKot(this._repository, [this._layout = const KotLayout()]);

  final PrinterRepository _repository;
  final KotLayout _layout;

  Future<PrintOutcome> call(KotTicket ticket) async {
    final settings = await _repository.readSettings();
    final rows = _layout.compose(ticket, settings.paperWidth);
    final preview = rows.map((row) => row.text).join('\n');
    final device =
        settings.device ??
        (settings.allowsAutomaticChoice
            ? await _adoptOnlyPrinter(settings)
            : null);
    if (device == null) return PrinterMissing(preview);

    return switch (await _repository.printRows(device, rows)) {
      Success() => TicketPrinted(preview),
      Failed(:final failure) => PrintingFailed(preview, failure),
    };
  }

  Future<PrinterDevice?> _adoptOnlyPrinter(PrinterSettings settings) async {
    final found = await _repository.findPrinters();
    if (found is! Success<List<PrinterDevice>>) return null;

    final printers = found.value
        .where((device) => device.kind == PrinterKind.printer)
        .toList();
    if (printers.length != 1) return null;

    await _repository.saveSettings(
      PrinterSettings(device: printers.single, paperWidth: settings.paperWidth),
    );
    return printers.single;
  }
}
