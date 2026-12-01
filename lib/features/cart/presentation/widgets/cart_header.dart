import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/confirm_dialog.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({required this.itemCount, super.key});

  final int itemCount;

  Future<void> _confirmClear(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Clear the cart?',
      message: 'Every item will be removed from this order.',
      confirmLabel: 'Clear cart',
    );
    if (isConfirmed) await cart.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              itemCount == 1 ? '1 item' : '$itemCount items',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          TextButton.icon(
            onPressed: () => _confirmClear(context),
            icon: const Icon(Icons.delete_sweep_outlined),
            label: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}
