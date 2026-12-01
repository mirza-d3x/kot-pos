import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';

class FakePrinterRepository implements PrinterRepository {
  FakePrinterRepository({
    this.settings = const PrinterSettings(),
    this.printers = const [],
    this.printResult = const Success(null),
    this.connectResult = const Success(null),
  });

  PrinterSettings settings;
  final List<PrinterDevice> printers;
  final Result<void> printResult;
  Result<void> connectResult;
  PrinterDevice? connected;
  final List<List<TicketRow>> printedRows = [];

  @override
  Future<Result<List<PrinterDevice>>> findPrinters() async => Success(printers);

  @override
  Future<PrinterSettings> readSettings() async => settings;

  @override
  Future<void> saveSettings(PrinterSettings value) async => settings = value;

  @override
  Future<Result<void>> printRows(
    PrinterDevice device,
    List<TicketRow> rows,
  ) async {
    printedRows.add(rows);
    return printResult;
  }

  @override
  Future<Result<void>> connect(PrinterDevice device) async {
    if (connectResult is Success) connected = device;
    return connectResult;
  }

  @override
  Future<void> disconnect() async => connected = null;

  @override
  Future<bool> isConnected(PrinterDevice device) async {
    return device.isSameDevice(connected);
  }
}
