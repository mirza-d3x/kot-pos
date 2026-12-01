import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';

import '../../../helpers/fake_printer_repository.dart';

void main() {
  PrinterDevice device(String name, PrinterKind kind) {
    return PrinterDevice(id: name, name: name, kind: kind);
  }

  final earbuds = device('Earbuds', PrinterKind.other);
  final unnamed = device('MTP-II', PrinterKind.unidentified);
  final receipt = device('Receipt', PrinterKind.printer);
  late FakePrinterRepository repository;

  setUp(() {
    repository = FakePrinterRepository(printers: [earbuds, unnamed, receipt]);
  });

  List<String> namesOf(PrinterState state) {
    return [for (final printer in state.visiblePrinters) printer.name];
  }

  blocTest<PrinterCubit, PrinterState>(
    'hides other devices and lists printers first',
    build: () => PrinterCubit(repository),
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(namesOf(cubit.state), ['Receipt', 'MTP-II']);
      expect(cubit.state.hiddenDeviceCount, 1);
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'shows every paired device on request',
    build: () => PrinterCubit(repository),
    act: (cubit) async {
      await cubit.load();
      cubit.showAllDevices(isShown: true);
    },
    verify: (cubit) {
      expect(namesOf(cubit.state), ['Receipt', 'MTP-II', 'Earbuds']);
      expect(cubit.state.hiddenDeviceCount, 0);
    },
  );

  blocTest<PrinterCubit, PrinterState>(
    'keeps the chosen device visible whatever it reports',
    setUp: () => repository.settings = PrinterSettings(
      device: PrinterDevice(id: earbuds.id, name: earbuds.name),
    ),
    build: () => PrinterCubit(repository),
    act: (cubit) => cubit.load(),
    verify: (cubit) => expect(namesOf(cubit.state), contains('Earbuds')),
  );
}
