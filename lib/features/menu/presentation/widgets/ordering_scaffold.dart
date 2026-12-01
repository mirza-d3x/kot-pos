import 'package:kot_pos/features/cart/presentation/widgets/cart_panel.dart';
import 'package:kot_pos/features/cart/presentation/widgets/cart_summary_bar.dart';
import 'package:material_ui/material_ui.dart';

class OrderingScaffold extends StatelessWidget {
  const OrderingScaffold({required this.appBar, required this.body, super.key});

  static const _sideCartBreakpoint = 840.0;
  static const _sideCartWidth = 360.0;

  final PreferredSizeWidget appBar;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final hasSideCart = MediaQuery.sizeOf(context).width >= _sideCartBreakpoint;

    return Scaffold(
      appBar: appBar,
      body: Row(
        children: [
          Expanded(child: body),
          if (hasSideCart) ...[
            const VerticalDivider(width: 1),
            const SizedBox(width: _sideCartWidth, child: CartPanel()),
          ],
        ],
      ),
      bottomNavigationBar: hasSideCart ? null : const CartSummaryBar(),
    );
  }
}
