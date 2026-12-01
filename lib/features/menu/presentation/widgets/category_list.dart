import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kot_pos/app/router/app_routes.dart';
import 'package:kot_pos/core/widgets/message_view.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:kot_pos/features/menu/presentation/widgets/category_row.dart';
import 'package:material_ui/material_ui.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        final categories = state.categories;
        if (categories.isEmpty) {
          if (!state.isLoaded || state.isRefreshing) {
            return const SizedBox.shrink();
          }
          return const MessageView(
            'No categories to show yet.',
            icon: Icons.category_outlined,
          );
        }
        return RefreshIndicator(
          onRefresh: context.read<CategoriesCubit>().refresh,
          child: ListView.separated(
            padding: const EdgeInsets.all(12),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryRow(
                key: ValueKey(category.id),
                category: category,
                onTap: () {
                  context.read<CategoriesCubit>().select(category.id);
                  context.push(AppRoutes.products);
                },
              );
            },
          ),
        );
      },
    );
  }
}
