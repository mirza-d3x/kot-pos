import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/features/printing/data/datasources/drift_printer_settings_store.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';

void main() {
  late AppDatabase database;
  late DriftPrinterSettingsStore store;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    store = DriftPrinterSettingsStore(database);
  });

  tearDown(() => database.close());

  test('has no printer until one is chosen', () async {
    expect(await store.read(), const PrinterSettings());
  });

  test('remembers the chosen printer and paper width', () async {
    const settings = PrinterSettings(
      device: PrinterDevice(id: '00:11', name: 'Counter'),
      paperWidth: PaperWidth.mm58,
    );

    await store.write(settings);

    expect(await store.read(), settings);
  });

  test('remembers that the user disconnected', () async {
    await store.write(const PrinterSettings(allowsAutomaticChoice: false));

    expect((await store.read()).allowsAutomaticChoice, isFalse);
  });

  test('keeps only the latest settings', () async {
    await store.write(const PrinterSettings(paperWidth: PaperWidth.mm58));
    await store.write(const PrinterSettings(paperWidth: PaperWidth.mm80));

    expect(
      await database.select(database.printerPreferences).get(),
      hasLength(1),
    );
  });
}
