import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';
import 'package:material_ui/material_ui.dart';

class PairedDeviceTile extends StatelessWidget {
  const PairedDeviceTile({
    required this.device,
    required this.isSelected,
    super.key,
  });

  final PrinterDevice device;
  final bool isSelected;

  String get _description => switch (device.kind) {
    PrinterKind.printer => 'Printer',
    PrinterKind.unidentified => 'Type not reported',
    PrinterKind.other => 'Not a printer',
  };

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        device.kind == PrinterKind.printer ? Icons.print : Icons.bluetooth,
      ),
      title: Text(device.name),
      subtitle: Text('$_description  •  ${device.id}'),
      selected: isSelected,
      trailing: isSelected ? const Icon(Icons.check_circle) : null,
      onTap: () => context.read<PrinterCubit>().connect(device),
    );
  }
}
