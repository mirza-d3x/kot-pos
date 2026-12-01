import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/cart/presentation/widgets/quantity_stepper.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';
import 'package:material_ui/material_ui.dart';

class ProductTileFooter extends StatelessWidget {
  const ProductTileFooter({
    required this.product,
    required this.onAdd,
    super.key,
  });

  static const height = 48.0;

  final Product product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: BlocSelector<CartCubit, Cart, int>(
        selector: (cart) => cart.quantityOf(product.id),
        builder: (context, quantity) {
          if (quantity == 0) {
            return Align(
              alignment: Alignment.centerRight,
              child: product.isLocked
                  ? const Text('Unavailable')
                  : IconButton.filled(
                      onPressed: onAdd,
                      icon: const Icon(Icons.add, semanticLabel: 'Add to cart'),
                    ),
            );
          }
          final cart = context.read<CartCubit>();

          return FittedBox(
            fit: BoxFit.scaleDown,
            child: QuantityStepper(
              quantity: quantity,
              onDecrease: () => cart.setQuantity(product.id, quantity - 1),
              onIncrease: () => cart.setQuantity(product.id, quantity + 1),
            ),
          );
        },
      ),
    );
  }
}
