import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/error_banner.dart';
import 'package:kot_pos/core/widgets/message_view.dart';
import 'package:kot_pos/features/menu/presentation/bloc/products_bloc.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_grid_layout.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_grid_skeleton.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_search_field.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_tile.dart';
import 'package:material_ui/material_ui.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProductsBloc>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
          child: ProductSearchField(
            onChanged: (query) => bloc.add(ProductsQueryChanged(query)),
          ),
        ),
        const _RefreshStatus(),
        const Expanded(child: _ProductGrid()),
      ],
    );
  }
}

class _RefreshStatus extends StatelessWidget {
  const _RefreshStatus();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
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
                onRetry: () => context.read<ProductsBloc>().add(
                  const ProductsRefreshRequested(),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid();

  Future<void> _refresh(ProductsBloc bloc) async {
    bloc.add(const ProductsRefreshRequested());
    await bloc.stream.firstWhere(
      (state) => !state.isRefreshing,
      orElse: () => bloc.state,
    );
  }

  bool _changesGrid(ProductsState previous, ProductsState current) {
    return previous.products != current.products || current.products.isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      buildWhen: _changesGrid,
      builder: (context, state) {
        if (state.products.isEmpty) {
          if (!state.isLoaded || state.isRefreshing) {
            return const ProductGridSkeleton();
          }
          return MessageView(
            'No products found.',
            icon: Icons.search_off,
            hint: 'Try another word or refresh the list.',
            action: OutlinedButton.icon(
              onPressed: () => context.read<ProductsBloc>().add(
                const ProductsRefreshRequested(),
              ),
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () => _refresh(context.read<ProductsBloc>()),
          child: GridView.builder(
            padding: productGridPadding,
            physics: const AlwaysScrollableScrollPhysics(),
            gridDelegate: productGridDelegate(context),
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              final product = state.products[index];
              return ProductTile(key: ValueKey(product.id), product: product);
            },
          ),
        );
      },
    );
  }
}
