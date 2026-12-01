import 'package:kot_pos/features/cart/presentation/widgets/hold_repeat_button.dart';
import 'package:material_ui/material_ui.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
    super.key,
  });

  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        HoldRepeatButton(
          icon: Icons.remove,
          label: 'Decrease quantity',
          onPressed: onDecrease,
          canRepeat: quantity > 1,
        ),
        SizedBox(
          width: 48,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        HoldRepeatButton(
          icon: Icons.add,
          label: 'Increase quantity',
          onPressed: onIncrease,
        ),
      ],
    );
  }
}
