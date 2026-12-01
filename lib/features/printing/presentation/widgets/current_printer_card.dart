import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CurrentPrinterCard extends StatelessWidget {
  const CurrentPrinterCard({required this.state, super.key});

  final PrinterState state;

  @override
  Widget build(BuildContext context) {
    final device = state.settings.device;

    return Card(
      child: device == null
          ? const ListTile(
              leading: Icon(Icons.bluetooth_disabled),
              title: Text('No printer selected'),
              subtitle: Text('Tap a device below to connect.'),
            )
          : _SelectedPrinter(device: device, state: state),
    );
  }
}

class _SelectedPrinter extends StatelessWidget {
  const _SelectedPrinter({required this.device, required this.state});

  final PrinterDevice device;
  final PrinterState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrinterCubit>();
    final isConnected = state.connection == PrinterConnectionStatus.connected;
    final isConnecting = state.connection == PrinterConnectionStatus.connecting;
    final status = switch (state.connection) {
      PrinterConnectionStatus.connected => 'Connected',
      PrinterConnectionStatus.connecting => 'Connecting…',
      PrinterConnectionStatus.disconnected =>
        state.errorMessage ?? 'Not connected',
    };

    return Column(
      children: [
        ListTile(
          leading: Icon(
            isConnected ? Icons.bluetooth_connected : Icons.bluetooth,
            color: isConnected ? Theme.of(context).colorScheme.primary : null,
          ),
          title: Text(device.name),
          subtitle: Text(status),
        ),
        if (isConnecting) const LinearProgressIndicator(),
        OverflowBar(
          alignment: MainAxisAlignment.end,
          spacing: 8,
          children: [
            if (isConnected)
              OutlinedButton(
                onPressed: cubit.disconnect,
                child: const Text('Disconnect'),
              )
            else ...[
              TextButton(
                onPressed: isConnecting ? null : cubit.disconnect,
                child: const Text('Remove'),
              ),
              FilledButton(
                onPressed: isConnecting ? null : () => cubit.connect(device),
                child: const Text('Connect'),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
