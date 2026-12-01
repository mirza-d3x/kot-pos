import 'package:kot_pos/features/printing/data/datasources/printer_settings_store.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';

class InMemoryPrinterSettingsStore implements PrinterSettingsStore {
  PrinterSettings settings = const PrinterSettings();

  @override
  Future<PrinterSettings> read() async => settings;

  @override
  Future<void> write(PrinterSettings value) async => settings = value;
}
