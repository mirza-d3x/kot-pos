import 'package:dio/dio.dart';
import 'package:kot_pos/core/config/pos_defaults.dart';
import 'package:kot_pos/features/menu/data/models/category_model.dart';
import 'package:kot_pos/features/menu/data/models/product_model.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';

class MenuRemoteDataSource {
  const MenuRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Category>> fetchCategories() async {
    final response = await _dio.get<Object?>('/menu/master-data');

    if (response.data case {
      'data': {'categories': final List<Object?> items},
    }) {
      return items.map(CategoryModel.fromJson).toList();
    }
    throw FormatException('Unreadable category reply', response.data);
  }

  Future<List<Product>> fetchProducts(int categoryId) async {
    final response = await _dio.get<Object?>(
      '/menu/categories/$categoryId/sub-categories/0/products',
      queryParameters: {
        'orderTypeId': PosDefaults.takeAwayOrderTypeId,
        'zoneId': PosDefaults.timeZone,
        'providerOwnStatus': true,
      },
    );

    if (response.data case {'data': final List<Object?> items}) {
      return items.map(ProductModel.fromJson).toList();
    }
    throw FormatException('Unreadable product reply', response.data);
  }
}
