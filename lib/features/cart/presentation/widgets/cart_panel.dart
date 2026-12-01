import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/message_view.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/cart/presentation/widgets/cart_header.dart';
import 'package:kot_pos/features/cart/presentation/widgets/cart_line_tile.dart';
import 'package:kot_pos/features/cart/presentation/widgets/cart_totals.dart';
import 'package:kot_pos/features/order/presentation/widgets/submit_order_button.dart';
import 'package:material_ui/material_ui.dart';

class CartPanel extends StatelessWidget {
  const CartPanel({super.key});

  static const _largestFooterShare = 0.6;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, Cart>(
      builder: (context, cart) {
        if (cart.isEmpty) {
          return const MessageView(
            'The cart is empty.',
            icon: Icons.shopping_cart_outlined,
            hint: 'Tap a product to add it.',
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) => Column(
            children: [
              CartHeader(itemCount: cart.totalQuantity),
              Expanded(child: _CartLines(cart: cart)),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: constraints.maxHeight * _largestFooterShare,
                ),
                child: _CartFooter(cart: cart),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CartLines extends StatelessWidget {
  const _CartLines({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      itemCount: cart.lines.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final line = cart.lines[index];
        return CartLineTile(
          key: ValueKey(line.productId),
          line: line,
          index: index,
        );
      },
    );
  }
}

class _CartFooter extends StatelessWidget {
  const _CartFooter({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CartTotals(cart: cart),
              const SizedBox(height: 12),
              const SubmitOrderButton(),
            ],
          ),
        ),
      ),
    );
  }
}
