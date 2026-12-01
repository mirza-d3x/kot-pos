import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/cart/presentation/widgets/cart_panel.dart';
import 'package:kot_pos/features/order/presentation/cubit/order_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<OrderCubit, OrderState, bool>(
      selector: (state) => state is OrderSubmitting,
      builder: (context, isSubmitting) => PopScope(
        canPop: !isSubmitting,
        child: Scaffold(
          appBar: AppBar(title: const Text('Cart')),
          body: const CartPanel(),
        ),
      ),
    );
  }
}
