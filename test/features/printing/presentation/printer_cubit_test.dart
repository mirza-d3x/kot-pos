import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';

import '../../../helpers/fake_printer_repository.dart';

void main() {
  const kitchen = PrinterDevice(id: '00:11', name: 'Kitchen');
  const counter = PrinterDevice(id: '00:22', name: 'Counter');

  late FakePrinterRepository repository;

  setUp(() {
    repository = FakePrinterRepository(printers: const [kitchen, counter]);
  });

  blocTest<PrinterCubit, PrinterState>(
    'shows the saved printer and whether it is connected',
    setUp: () => repository
      ..settings = const PrinterSettings(device: kitchen)
      ..connected = kitchen,
    build: () => PrinterCubit(repository),
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.settings.device, kitchen);
      expect(cubit.state.connection, PrinterConnectionStatus.connected);
      expect(cubit.state.printers, hasLength(2));
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'connects once and saves the chosen printer',
    build: () => PrinterCubit(repository),
    act: (cubit) => cubit.connect(kitchen),
    expect: () => const [
      PrinterState(
        settings: PrinterSettings(device: kitchen),
        connection: PrinterConnectionStatus.connecting,
      ),
      PrinterState(
        settings: PrinterSettings(device: kitchen),
        connection: PrinterConnectionStatus.connected,
      ),
    ],
    verify: (_) => expect(repository.connected, kitchen),
  );

  blocTest<PrinterCubit, PrinterState>(
    'changes to another printer',
    build: () => PrinterCubit(repository),
    act: (cubit) async {
      await cubit.connect(kitchen);
      await cubit.connect(counter);
    },
    verify: (cubit) {
      expect(cubit.state.settings.device, counter);
      expect(repository.connected, counter);
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'explains a printer that cannot be reached and keeps the choice',
    setUp: () => repository.connectResult = const Failed(
      PrinterFailure('Turn on Bluetooth.'),
    ),
    build: () => PrinterCubit(repository),
    act: (cubit) => cubit.connect(kitchen),
    verify: (cubit) {
      expect(cubit.state.connection, PrinterConnectionStatus.disconnected);
      expect(cubit.state.errorMessage, 'Turn on Bluetooth.');
      expect(cubit.state.settings.device, kitchen);
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'disconnects, forgets the printer and stops choosing one by itself',
    build: () => PrinterCubit(repository),
    act: (cubit) async {
      await cubit.connect(kitchen);
      await cubit.disconnect();
    },
    verify: (cubit) {
      expect(cubit.state.connection, PrinterConnectionStatus.disconnected);
      expect(repository.connected, isNull);
      expect(repository.settings.device, isNull);
      expect(repository.settings.allowsAutomaticChoice, isFalse);
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'keeps the chosen printer when the paper width changes',
    build: () => PrinterCubit(repository),
    act: (cubit) async {
      await cubit.connect(kitchen);
      await cubit.selectPaperWidth(PaperWidth.mm58);
    },
    verify: (_) => expect(
      repository.settings,
      const PrinterSettings(device: kitchen, paperWidth: PaperWidth.mm58),
    ),
  );
}
