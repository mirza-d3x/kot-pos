import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';

abstract interface class PrinterSettingsStore {
  Future<PrinterSettings> read();

  Future<void> write(PrinterSettings settings);
}
