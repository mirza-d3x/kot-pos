import 'package:drift/drift.dart';

@DataClassName('CartRecord')
class CartRecords extends Table {
  IntColumn get productId => integer()();

  IntColumn get vatId => integer()();

  TextColumn get name => text()();

  IntColumn get priceFils => integer()();

  RealColumn get vatPercent => real()();

  IntColumn get quantity => integer()();

  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {productId};
}

@DataClassName('PrinterPreference')
class PrinterPreferences extends Table {
  IntColumn get id => integer()();

  TextColumn get deviceId => text().nullable()();

  TextColumn get deviceName => text().nullable()();

  TextColumn get paperWidth => text()();

  BoolColumn get allowsAutomaticChoice => boolean()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SyncStamp')
class SyncStamps extends Table {
  TextColumn get key => text()();

  DateTimeColumn get syncedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('CategoryRecord')
class CategoryRecords extends Table {
  IntColumn get categoryId => integer()();

  TextColumn get name => text()();

  TextColumn get arabicName => text()();

  TextColumn get colorCode => text()();

  TextColumn get imageUrl => text().nullable()();

  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {categoryId};
}

@DataClassName('ProductRecord')
class ProductRecords extends Table {
  IntColumn get categoryId => integer()();

  IntColumn get productId => integer()();

  TextColumn get name => text()();

  TextColumn get arabicName => text()();

  TextColumn get colorCode => text()();

  TextColumn get imageUrl => text().nullable()();

  IntColumn get priceFils => integer()();

  IntColumn get vatId => integer()();

  RealColumn get vatPercent => real()();

  BoolColumn get isLocked => boolean()();

  IntColumn get position => integer()();

  @override
  Set<Column<Object>> get primaryKey => {categoryId, productId};
}
