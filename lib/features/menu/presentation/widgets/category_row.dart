import 'package:kot_pos/core/widgets/default_image.dart';
import 'package:kot_pos/core/widgets/optimized_image.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:material_ui/material_ui.dart';

class CategoryRow extends StatelessWidget {
  const CategoryRow({required this.category, required this.onTap, super.key});

  static const _imageSize = 64.0;
  static const _imageRadius = 12.0;

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(_imageRadius),
                child: SizedBox.square(
                  dimension: _imageSize,
                  child: OptimizedImage(
                    url: category.imageUrl,
                    fallback: DefaultImage(
                      DefaultImageKind.category,
                      colorCode: category.colorCode,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (category.arabicName.isNotEmpty)
                      Text(
                        category.arabicName,
                        textDirection: TextDirection.rtl,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
