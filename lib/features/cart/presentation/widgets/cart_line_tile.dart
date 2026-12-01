import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/money_display.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/cart/presentation/widgets/line_editor_sheet.dart';
import 'package:kot_pos/features/cart/presentation/widgets/quantity_stepper.dart';
import 'package:kot_pos/features/cart/presentation/widgets/swipe_background.dart';
import 'package:material_ui/material_ui.dart';

class CartLineTile extends StatelessWidget {
  const CartLineTile({required this.line, required this.index, super.key});

  final CartLine line;
  final int index;

  Future<void> _edit(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final edited = await showLineEditor(
      context,
      line: line,
      actionLabel: 'Update cart',
    );
    if (edited != null) await cart.replace(edited);
  }

  void _remove(BuildContext context) {
    final cart = context.read<CartCubit>();
    final messenger = ScaffoldMessenger.of(context);

    cart.setQuantity(line.productId, 0);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${line.name} removed'),
          persist: false,
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => cart.restoreLine(index, line),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cart = context.read<CartCubit>();

    return Dismissible(
      key: ValueKey(line.productId),
      direction: DismissDirection.endToStart,
      background: const SwipeBackground(),
      onDismissed: (_) => _remove(context),
      child: Card(
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: () => _edit(context),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        line.name,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Text(
                        line.netAmount.withCurrency,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: '${line.price.withCurrency} each  '),
                            const WidgetSpan(
                              child: Icon(Icons.edit_outlined, size: 16),
                            ),
                          ],
                        ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    QuantityStepper(
                      quantity: line.quantity,
                      onDecrease: () => line.quantity == 1
                          ? _remove(context)
                          : cart.setQuantity(line.productId, line.quantity - 1),
                      onIncrease: () =>
                          cart.setQuantity(line.productId, line.quantity + 1),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
