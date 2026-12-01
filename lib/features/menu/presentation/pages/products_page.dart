import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:kot_pos/features/menu/presentation/widgets/category_bar.dart';
import 'package:kot_pos/features/menu/presentation/widgets/category_status.dart';
import 'package:kot_pos/features/menu/presentation/widgets/ordering_scaffold.dart';
import 'package:kot_pos/features/menu/presentation/widgets/printer_button.dart';
import 'package:kot_pos/features/menu/presentation/widgets/selected_category_products.dart';
import 'package:material_ui/material_ui.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OrderingScaffold(
      appBar: AppBar(
        title: BlocSelector<CategoriesCubit, CategoriesState, String>(
          selector: (state) => state.selectedCategory?.name ?? 'Products',
          builder: (context, name) => Text(name),
        ),
        actions: const [PrinterButton()],
      ),
      body: const Column(
        children: [
          CategoryStatus(),
          CategoryBar(),
          Expanded(child: SelectedCategoryProducts()),
        ],
      ),
    );
  }
}
