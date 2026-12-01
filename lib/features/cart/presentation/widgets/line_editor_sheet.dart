import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/config/pos_defaults.dart';
import 'package:kot_pos/core/widgets/money_display.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/cart/presentation/cubit/line_editor_cubit.dart';
import 'package:kot_pos/features/cart/presentation/widgets/quantity_stepper.dart';
import 'package:material_ui/material_ui.dart';

Future<CartLine?> showLineEditor(
  BuildContext context, {
  required CartLine line,
  required String actionLabel,
}) {
  return showModalBottomSheet<CartLine>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => BlocProvider(
      create: (_) => LineEditorCubit(line),
      child: _LineEditorSheet(actionLabel: actionLabel),
    ),
  );
}

class _LineEditorSheet extends StatelessWidget {
  const _LineEditorSheet({required this.actionLabel});

  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final editor = context.read<LineEditorCubit>();
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: BlocBuilder<LineEditorCubit, LineEditorState>(
        builder: (context, state) {
          final edited = state.editedLine;

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(state.line.name, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 20),
              Center(
                child: QuantityStepper(
                  quantity: state.quantity,
                  onDecrease: editor.decreaseQuantity,
                  onIncrease: editor.increaseQuantity,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                initialValue: state.priceText,
                onChanged: editor.changePrice,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[0-9.]')),
                ],
                decoration: InputDecoration(
                  labelText: 'Price for one',
                  prefixText: '${PosDefaults.currency} ',
                  errorText: edited == null ? 'Enter a price above zero' : null,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                edited == null
                    ? ''
                    : 'Plus VAT ${edited.vatAmount.withCurrency}',
                textAlign: TextAlign.end,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: edited == null
                    ? null
                    : () => Navigator.of(context).pop(edited),
                child: Text(
                  edited == null
                      ? actionLabel
                      : '$actionLabel  •  ${edited.netAmount.withCurrency}',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
