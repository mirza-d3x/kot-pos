import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kot_pos/app/router/app_routes.dart';
import 'package:kot_pos/core/widgets/money_display.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CartSummaryBar extends StatelessWidget {
  const CartSummaryBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, Cart>(
      builder: (context, cart) {
        if (cart.isEmpty) return const SizedBox.shrink();

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: FilledButton(
              onPressed: () => context.push(AppRoutes.cart),
              child: Row(
                children: [
                  Badge.count(
                    count: cart.totalQuantity,
                    child: const Icon(Icons.shopping_cart_outlined),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(child: Text('View cart')),
                  Text(cart.netAmount.withCurrency),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
