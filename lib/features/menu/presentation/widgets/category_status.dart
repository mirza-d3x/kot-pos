import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/error_banner.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CategoryStatus extends StatelessWidget {
  const CategoryStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      buildWhen: (previous, current) =>
          previous.isRefreshing != current.isRefreshing ||
          previous.errorMessage != current.errorMessage,
      builder: (context, state) {
        final errorMessage = state.errorMessage;

        return Column(
          children: [
            if (state.isRefreshing) const LinearProgressIndicator(),
            if (errorMessage != null)
              ErrorBanner(
                message: errorMessage,
                onRetry: context.read<CategoriesCubit>().refresh,
              ),
          ],
        );
      },
    );
  }
}
