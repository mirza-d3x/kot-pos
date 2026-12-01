import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/order/presentation/cubit/order_cubit.dart';
import 'package:material_ui/material_ui.dart';

class SubmitOrderButton extends StatelessWidget {
  const SubmitOrderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderCubit, OrderState>(
      builder: (context, state) {
        final isSubmitting = state is OrderSubmitting;

        return FilledButton.icon(
          onPressed: isSubmitting
              ? null
              : () => context.read<OrderCubit>().submit(
                  context.read<CartCubit>().state,
                ),
          icon: isSubmitting
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.send),
          label: Text(isSubmitting ? 'Sending…' : 'Send to kitchen'),
        );
      },
    );
  }
}
