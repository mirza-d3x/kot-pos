import 'package:kot_pos/features/menu/data/models/json_text.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';

abstract final class CategoryModel {
  static Category fromJson(Object? json) {
    if (json
        case {'categoryId': final int id, 'categoryName': final String name} &&
            final Map<Object?, Object?> fields) {
      return Category(
        id: id,
        name: name.trim(),
        arabicName: textOf(fields['arabicName']),
        colorCode: textOf(fields['colorCode']),
        imageUrl: optionalTextOf(fields['imageUrl']),
      );
    }
    throw FormatException('Unreadable category', json);
  }
}
