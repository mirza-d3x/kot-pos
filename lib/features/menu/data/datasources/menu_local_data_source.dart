import 'package:drift/drift.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

class MenuLocalDataSource {
  const MenuLocalDataSource(this._database);

  final AppDatabase _database;

  static const categoriesKey = 'categories';

  static String productsKey(int categoryId) => 'products:$categoryId';

  Future<DateTime?> syncedAt(String key) async {
    final query = _database.select(_database.syncStamps)
      ..where((stamp) => stamp.key.equals(key));
    final stamp = await query.getSingleOrNull();
    return stamp?.syncedAt;
  }

  Future<void> clear() {
    return _database.transaction(() async {
      await _database.delete(_database.productRecords).go();
      await _database.delete(_database.categoryRecords).go();
      await _database.delete(_database.syncStamps).go();
    });
  }

  Stream<List<Category>> watchCategories() {
    final query = _database.select(_database.categoryRecords)
      ..orderBy([(record) => OrderingTerm.asc(record.position)]);

    return query.watch().map((records) => records.map(_toCategory).toList());
  }

  Future<void> replaceCategories(List<Category> categories, DateTime syncedAt) {
    return _database.transaction(() async {
      await _stamp(categoriesKey, syncedAt);
      await _database.delete(_database.categoryRecords).go();
      await _database.batch((batch) {
        batch.insertAll(_database.categoryRecords, [
          for (final (position, category) in categories.indexed)
            _toCategoryRecord(category, position),
        ], mode: InsertMode.insertOrReplace);
      });
    });
  }

  Stream<List<Product>> watchProducts(int categoryId, String search) {
    final query = _database.select(_database.productRecords)
      ..where((record) => record.categoryId.equals(categoryId))
      ..orderBy([(record) => OrderingTerm.asc(record.position)]);

    final text = search.trim();
    if (text.isNotEmpty) {
      query.where(
        (record) =>
            record.name.contains(text) | record.arabicName.contains(text),
      );
    }

    return query.watch().map((records) => records.map(_toProduct).toList());
  }

  Future<void> replaceProducts(
    int categoryId,
    List<Product> products,
    DateTime syncedAt,
  ) {
    return _database.transaction(() async {
      await _stamp(productsKey(categoryId), syncedAt);
      final previous = _database.delete(_database.productRecords)
        ..where((record) => record.categoryId.equals(categoryId));
      await previous.go();
      await _database.batch((batch) {
        batch.insertAll(_database.productRecords, [
          for (final (position, product) in products.indexed)
            _toProductRecord(categoryId, product, position),
        ], mode: InsertMode.insertOrReplace);
      });
    });
  }

  Future<void> _stamp(String key, DateTime syncedAt) {
    return _database
        .into(_database.syncStamps)
        .insertOnConflictUpdate(SyncStamp(key: key, syncedAt: syncedAt));
  }

  Category _toCategory(CategoryRecord record) {
    return Category(
      id: record.categoryId,
      name: record.name,
      arabicName: record.arabicName,
      colorCode: record.colorCode,
      imageUrl: record.imageUrl,
    );
  }

  CategoryRecord _toCategoryRecord(Category category, int position) {
    return CategoryRecord(
      categoryId: category.id,
      name: category.name,
      arabicName: category.arabicName,
      colorCode: category.colorCode,
      imageUrl: category.imageUrl,
      position: position,
    );
  }

  Product _toProduct(ProductRecord record) {
    return Product(
      id: record.productId,
      name: record.name,
      price: Money.fils(record.priceFils),
      vatId: record.vatId,
      vatPercent: record.vatPercent,
      arabicName: record.arabicName,
      colorCode: record.colorCode,
      imageUrl: record.imageUrl,
      isLocked: record.isLocked,
    );
  }

  ProductRecord _toProductRecord(
    int categoryId,
    Product product,
    int position,
  ) {
    return ProductRecord(
      categoryId: categoryId,
      productId: product.id,
      name: product.name,
      arabicName: product.arabicName,
      colorCode: product.colorCode,
      imageUrl: product.imageUrl,
      priceFils: product.price.fils,
      vatId: product.vatId,
      vatPercent: product.vatPercent,
      isLocked: product.isLocked,
      position: position,
    );
  }
}
