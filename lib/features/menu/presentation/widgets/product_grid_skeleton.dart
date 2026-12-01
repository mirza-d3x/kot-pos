import 'package:kot_pos/features/menu/presentation/widgets/product_grid_layout.dart';
import 'package:material_ui/material_ui.dart';

class ProductGridSkeleton extends StatelessWidget {
  const ProductGridSkeleton({super.key});

  static const _placeholderCount = 6;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;

    return Semantics(
      label: 'Loading products',
      child: GridView.builder(
        padding: productGridPadding,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: productGridDelegate(context),
        itemCount: _placeholderCount,
        itemBuilder: (context, index) => Card(color: color),
      ),
    );
  }
}
