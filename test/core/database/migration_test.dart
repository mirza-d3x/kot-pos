import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/features/printing/data/datasources/drift_printer_settings_store.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';

void main() {
  test('upgrades the first database version and keeps the cart', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw
            ..execute(
              'CREATE TABLE cart_records (product_id INTEGER NOT NULL, '
              'vat_id INTEGER NOT NULL, name TEXT NOT NULL, '
              'price_fils INTEGER NOT NULL, vat_percent REAL NOT NULL, '
              'quantity INTEGER NOT NULL, position INTEGER NOT NULL, '
              'PRIMARY KEY (product_id))',
            )
            ..execute(
              'CREATE TABLE printer_preferences (id INTEGER NOT NULL, '
              'device_id TEXT, device_name TEXT, connection TEXT, '
              'paper_width TEXT NOT NULL, PRIMARY KEY (id))',
            )
            ..execute(
              "INSERT INTO cart_records VALUES (1, 1, 'Tea', 1000, 10, 2, 0)",
            )
            ..execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(database.close);

    final cart = await database.select(database.cartRecords).get();
    final settings = await DriftPrinterSettingsStore(database).read();

    expect(cart.single.quantity, 2);
    expect(settings, const PrinterSettings());
  });
}
