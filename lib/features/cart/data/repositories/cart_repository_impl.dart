import 'package:drift/drift.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  const CartRepositoryImpl(this._database);

  final AppDatabase _database;

  @override
  Future<Cart> load() async {
    final query = _database.select(_database.cartRecords)
      ..orderBy([(record) => OrderingTerm.asc(record.position)]);
    final records = await query.get();
    return Cart([for (final record in records) _toLine(record)]);
  }

  @override
  Future<void> save(Cart cart) {
    return _database.transaction(() async {
      await _database.delete(_database.cartRecords).go();
      await _database.batch((batch) {
        batch.insertAll(_database.cartRecords, [
          for (final (position, line) in cart.lines.indexed)
            _toRecord(line, position),
        ]);
      });
    });
  }

  CartLine _toLine(CartRecord record) {
    return CartLine(
      productId: record.productId,
      vatId: record.vatId,
      name: record.name,
      price: Money.fils(record.priceFils),
      vatPercent: record.vatPercent,
      quantity: record.quantity,
    );
  }

  CartRecord _toRecord(CartLine line, int position) {
    return CartRecord(
      productId: line.productId,
      vatId: line.vatId,
      name: line.name,
      priceFils: line.price.fils,
      vatPercent: line.vatPercent,
      quantity: line.quantity,
      position: position,
    );
  }
}
