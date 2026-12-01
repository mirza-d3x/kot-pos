import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:kot_pos/features/menu/presentation/widgets/category_avatar.dart';
import 'package:material_ui/material_ui.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) => SizedBox(
        height: 64,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemCount: state.categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final category = state.categories[index];
            return _CategoryChip(
              category: category,
              isSelected: category.id == state.selectedId,
            );
          },
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.category, required this.isSelected});

  final Category category;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ChoiceChip(
        avatar: CategoryAvatar(category: category),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        showCheckmark: false,
        label: Text(category.name),
        selected: isSelected,
        onSelected: (_) => context.read<CategoriesCubit>().select(category.id),
      ),
    );
  }
}
