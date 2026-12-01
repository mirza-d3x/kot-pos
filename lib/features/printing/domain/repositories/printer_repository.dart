import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';

abstract interface class PrinterRepository {
  Future<Result<List<PrinterDevice>>> findPrinters();

  Future<PrinterSettings> readSettings();

  Future<void> saveSettings(PrinterSettings settings);

  Future<Result<void>> connect(PrinterDevice device);

  Future<void> disconnect();

  Future<bool> isConnected(PrinterDevice device);

  Future<Result<void>> printRows(PrinterDevice device, List<TicketRow> rows);
}
