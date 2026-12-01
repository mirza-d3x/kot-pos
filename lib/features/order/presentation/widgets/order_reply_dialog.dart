import 'package:material_ui/material_ui.dart';

Future<void> showOrderReplyDialog(
  BuildContext context, {
  required bool isSuccess,
  required String message,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      final colors = Theme.of(context).colorScheme;

      return AlertDialog(
        icon: Icon(
          isSuccess ? Icons.check_circle : Icons.error,
          size: 48,
          color: isSuccess ? colors.primary : colors.error,
        ),
        title: Text(isSuccess ? 'Order accepted' : 'Order not sent'),
        content: SingleChildScrollView(
          child: Text(message, textAlign: TextAlign.center),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      );
    },
  );
}
