import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/message_view.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';
import 'package:kot_pos/features/printing/presentation/widgets/current_printer_card.dart';
import 'package:kot_pos/features/printing/presentation/widgets/paired_device_tile.dart';
import 'package:material_ui/material_ui.dart';

class PrinterSettingsPage extends StatelessWidget {
  const PrinterSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bluetooth printer'),
        actions: [
          IconButton(
            tooltip: 'Search again',
            onPressed: context.read<PrinterCubit>().load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: BlocBuilder<PrinterCubit, PrinterState>(
        builder: (context, state) => CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _PrinterSetup(state: state)),
            _PairedDevices(state: state),
          ],
        ),
      ),
    );
  }
}

class _PrinterSetup extends StatelessWidget {
  const _PrinterSetup({required this.state});

  final PrinterState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PrinterCubit>();
    final hidden = state.hiddenDeviceCount;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.isSearching) const LinearProgressIndicator(),
          CurrentPrinterCard(state: state),
          const SizedBox(height: 16),
          SegmentedButton<PaperWidth>(
            segments: const [
              ButtonSegment(value: PaperWidth.mm58, label: Text('58 mm paper')),
              ButtonSegment(value: PaperWidth.mm80, label: Text('80 mm paper')),
            ],
            selected: {state.settings.paperWidth},
            onSelectionChanged: (selection) {
              cubit.selectPaperWidth(selection.first);
            },
          ),
          SwitchListTile(
            title: const Text('Show all paired devices'),
            subtitle: hidden == 0 ? null : Text('$hidden hidden: not printers'),
            value: state.showsAllDevices,
            onChanged: (isShown) => cubit.showAllDevices(isShown: isShown),
          ),
          Text(
            'Paired devices',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}

class _PairedDevices extends StatelessWidget {
  const _PairedDevices({required this.state});

  final PrinterState state;

  @override
  Widget build(BuildContext context) {
    final devices = state.visiblePrinters;
    if (devices.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: MessageView(
          state.errorMessage ?? 'No printers found.',
          icon: Icons.print_disabled_outlined,
          hint:
              'Pair the printer in Android Bluetooth settings, then search '
              'again.',
        ),
      );
    }
    return SliverList.builder(
      itemCount: devices.length,
      itemBuilder: (context, index) {
        final device = devices[index];
        return PairedDeviceTile(
          device: device,
          isSelected: device.isSameDevice(state.settings.device),
        );
      },
    );
  }
}
