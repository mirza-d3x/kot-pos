import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

abstract interface class MenuRepository {
  Future<void> forget();

  List<Category>? rememberedCategories();

  List<Product>? rememberedProducts(int categoryId);

  Stream<List<Category>> watchCategories();

  Future<Result<void>> refreshCategories({bool force = false});

  Stream<List<Product>> watchProducts(int categoryId, {String query = ''});

  Future<Result<void>> refreshProducts(int categoryId, {bool force = false});
}
