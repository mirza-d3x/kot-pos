import 'package:go_router/go_router.dart';
import 'package:kot_pos/app/router/app_routes.dart';
import 'package:material_ui/material_ui.dart';

class PrinterButton extends StatelessWidget {
  const PrinterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Printer',
      onPressed: () => context.push(AppRoutes.printer),
      icon: const Icon(Icons.print_outlined),
    );
  }
}
