import 'package:kot_pos/core/widgets/money_display.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:material_ui/material_ui.dart';

class CartTotals extends StatelessWidget {
  const CartTotals({required this.cart, super.key});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final emphasis = Theme.of(context).textTheme.titleLarge;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TotalRow(label: 'Total (excl. VAT)', value: cart.amount.withCurrency),
        _TotalRow(label: 'VAT', value: cart.vatAmount.withCurrency),
        _TotalRow(
          label: 'Net amount',
          value: cart.netAmount.withCurrency,
          style: emphasis,
        ),
      ],
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.label, required this.value, this.style});

  final String label;
  final String value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 8,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
