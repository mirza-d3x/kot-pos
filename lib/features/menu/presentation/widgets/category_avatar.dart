import 'package:kot_pos/core/widgets/default_image.dart';
import 'package:kot_pos/core/widgets/optimized_image.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:material_ui/material_ui.dart';

class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar({required this.category, super.key});

  static const _size = 24.0;

  final Category category;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox.square(
        dimension: _size,
        child: OptimizedImage(
          url: category.imageUrl,
          fallback: DefaultImage(
            DefaultImageKind.category,
            colorCode: category.colorCode,
          ),
        ),
      ),
    );
  }
}
