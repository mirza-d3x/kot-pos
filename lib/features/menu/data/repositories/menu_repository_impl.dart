import 'package:dio/dio.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/network/failure_mapper.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_memory_cache.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';

class MenuRepositoryImpl implements MenuRepository {
  MenuRepositoryImpl(
    this._remote,
    this._local, {
    this.freshFor = const Duration(minutes: 30),
    this.now = DateTime.now,
  });

  final MenuRemoteDataSource _remote;
  final MenuLocalDataSource _local;
  final Duration freshFor;
  final DateTime Function() now;
  final MenuMemoryCache _memory = MenuMemoryCache();

  @override
  Future<void> forget() {
    _memory.clear();
    return _local.clear();
  }

  @override
  List<Category>? rememberedCategories() => _memory.categories;

  @override
  List<Product>? rememberedProducts(int categoryId) {
    return _memory.productsOf(categoryId);
  }

  @override
  Stream<List<Category>> watchCategories() {
    return _local.watchCategories().map((categories) {
      _memory.categories = categories;
      return categories;
    });
  }

  @override
  Future<Result<void>> refreshCategories({bool force = false}) {
    return _synchronise(MenuLocalDataSource.categoriesKey, force, () async {
      final categories = await _remote.fetchCategories();
      await _local.replaceCategories(categories, now());
    });
  }

  @override
  Stream<List<Product>> watchProducts(int categoryId, {String query = ''}) {
    final products = _local.watchProducts(categoryId, query);
    if (query.trim().isNotEmpty) return products;

    return products.map((products) {
      _memory.rememberProducts(categoryId, products);
      return products;
    });
  }

  @override
  Future<Result<void>> refreshProducts(int categoryId, {bool force = false}) {
    final key = MenuLocalDataSource.productsKey(categoryId);
    return _synchronise(key, force, () async {
      final products = await _remote.fetchProducts(categoryId);
      await _local.replaceProducts(categoryId, products, now());
    });
  }

  Future<bool> _isFresh(String key) async {
    final syncedAt = await _local.syncedAt(key);
    return syncedAt != null && now().difference(syncedAt) < freshFor;
  }

  Future<Result<void>> _synchronise(
    String key,
    bool force,
    Future<void> Function() copy,
  ) async {
    if (!force && await _isFresh(key)) return const Success(null);
    try {
      await copy();
      return const Success(null);
    } on DioException catch (error) {
      return Failed(error.toFailure());
    } on FormatException {
      return const Failed(UnexpectedFailure());
    }
  }
}
