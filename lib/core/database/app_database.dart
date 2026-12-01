import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:kot_pos/core/database/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    CartRecords,
    CategoryRecords,
    PrinterPreferences,
    ProductRecords,
    SyncStamps,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.open() : super(driftDatabase(name: 'kot_pos'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.deleteTable(printerPreferences.actualTableName);
        await migrator.createTable(printerPreferences);
      }
      if (from < 3) {
        await migrator.createTable(syncStamps);
      }
    },
  );
}
