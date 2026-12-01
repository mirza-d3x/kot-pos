import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';

import 'products.dart';

class FakeMenuRepository implements MenuRepository {
  final List<Category> categories = const [
    Category(id: 1, name: 'General'),
    Category(id: 2, name: 'Juice'),
  ];
  List<Product> products = [product()];
  final List<String> queries = [];
  Result<void> refreshResult = const Success(null);
  Duration refreshDelay = Duration.zero;
  int productRefreshes = 0;
  final List<bool> forcedRefreshes = [];
  List<Category>? remembered;
  List<Product>? rememberedInCategory;

  @override
  Future<void> forget() async {}

  @override
  List<Category>? rememberedCategories() => remembered;

  @override
  List<Product>? rememberedProducts(int categoryId) => rememberedInCategory;

  @override
  Stream<List<Category>> watchCategories() => Stream.value(categories);

  @override
  Future<Result<void>> refreshCategories({bool force = false}) async =>
      refreshResult;

  @override
  Stream<List<Product>> watchProducts(int categoryId, {String query = ''}) {
    queries.add(query);
    return Stream.value(products);
  }

  @override
  Future<Result<void>> refreshProducts(
    int categoryId, {
    bool force = false,
  }) async {
    productRefreshes++;
    forcedRefreshes.add(force);
    await Future<void>.delayed(refreshDelay);
    return refreshResult;
  }
}
