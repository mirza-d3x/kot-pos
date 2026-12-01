import 'package:kot_pos/features/menu/presentation/widgets/category_list.dart';
import 'package:kot_pos/features/menu/presentation/widgets/category_status.dart';
import 'package:kot_pos/features/menu/presentation/widgets/ordering_scaffold.dart';
import 'package:kot_pos/features/menu/presentation/widgets/printer_button.dart';
import 'package:kot_pos/features/menu/presentation/widgets/sign_out_button.dart';
import 'package:material_ui/material_ui.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OrderingScaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: const [PrinterButton(), SignOutButton()],
      ),
      body: const Column(
        children: [
          CategoryStatus(),
          Expanded(child: CategoryList()),
        ],
      ),
    );
  }
}
