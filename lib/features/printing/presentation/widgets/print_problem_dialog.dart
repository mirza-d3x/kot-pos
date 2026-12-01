import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';
import 'package:material_ui/material_ui.dart';

enum PrintDialogAction { choosePrinter }

Future<PrintDialogAction?> showPrintProblemDialog(
  BuildContext context,
  PrintProblem problem,
) {
  return showDialog<PrintDialogAction>(
    context: context,
    builder: (context) => _PrintProblemDialog(problem: problem),
  );
}

class _PrintProblemDialog extends StatelessWidget {
  const _PrintProblemDialog({required this.problem});

  final PrintProblem problem;

  @override
  Widget build(BuildContext context) {
    final (title, message) = switch (problem) {
      PrinterMissing() => (
        'No printer connected',
        'Select a printer to print this ticket.',
      ),
      PrintingFailed(:final failure) => ('Printing failed', failure.message),
    };

    return AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 16),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    problem.preview,
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(PrintDialogAction.choosePrinter),
          child: const Text('Choose printer'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
