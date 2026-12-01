import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/features/printing/data/datasources/printer_settings_store.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';

class DriftPrinterSettingsStore implements PrinterSettingsStore {
  const DriftPrinterSettingsStore(this._database);

  static const _singleRowId = 1;

  final AppDatabase _database;

  @override
  Future<PrinterSettings> read() async {
    final preference = await _database
        .select(_database.printerPreferences)
        .getSingleOrNull();
    if (preference == null) return const PrinterSettings();

    return PrinterSettings(
      device: _toDevice(preference),
      paperWidth: PaperWidth.values.byName(preference.paperWidth),
      allowsAutomaticChoice: preference.allowsAutomaticChoice,
    );
  }

  @override
  Future<void> write(PrinterSettings settings) {
    return _database
        .into(_database.printerPreferences)
        .insertOnConflictUpdate(
          PrinterPreference(
            id: _singleRowId,
            deviceId: settings.device?.id,
            deviceName: settings.device?.name,
            paperWidth: settings.paperWidth.name,
            allowsAutomaticChoice: settings.allowsAutomaticChoice,
          ),
        );
  }

  PrinterDevice? _toDevice(PrinterPreference preference) {
    final PrinterPreference(:deviceId, :deviceName) = preference;
    if (deviceId == null || deviceName == null) return null;
    return PrinterDevice(id: deviceId, name: deviceName);
  }
}
