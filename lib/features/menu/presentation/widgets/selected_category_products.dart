import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/message_view.dart';
import 'package:kot_pos/features/menu/presentation/bloc/products_bloc.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_grid_skeleton.dart';
import 'package:kot_pos/features/menu/presentation/widgets/products_view.dart';
import 'package:material_ui/material_ui.dart';

class SelectedCategoryProducts extends StatelessWidget {
  const SelectedCategoryProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CategoriesCubit, CategoriesState, (int?, bool)>(
      selector: (state) => (state.selectedId, state.isLoaded),
      builder: (context, selection) {
        final (categoryId, isLoaded) = selection;
        if (categoryId == null) {
          if (!isLoaded) return const ProductGridSkeleton();
          return const MessageView(
            'No categories to show yet.',
            icon: Icons.category_outlined,
          );
        }
        return BlocProvider(
          key: ValueKey(categoryId),
          create: (context) =>
              ProductsBloc(context.read(), categoryId: categoryId)
                ..add(const ProductsQueryChanged(''))
                ..add(const ProductsRefreshRequested(force: false)),
          child: const ProductsView(),
        );
      },
    );
  }
}
