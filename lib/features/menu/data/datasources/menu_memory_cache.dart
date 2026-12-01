import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

class MenuMemoryCache {
  MenuMemoryCache({this.capacity = 10});

  final int capacity;
  final Map<int, List<Product>> _products = {};

  List<Category>? categories;

  List<Product>? productsOf(int categoryId) {
    final products = _products.remove(categoryId);
    if (products != null) _products[categoryId] = products;
    return products;
  }

  void clear() {
    categories = null;
    _products.clear();
  }

  void rememberProducts(int categoryId, List<Product> products) {
    _products
      ..remove(categoryId)
      ..[categoryId] = products;
    if (_products.length > capacity) _products.remove(_products.keys.first);
  }
}
