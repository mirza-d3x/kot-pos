import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/data/datasources/printer_channel.dart';
import 'package:kot_pos/features/printing/data/repositories/printer_repository_impl.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';

import '../../../helpers/in_memory_printer_settings_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('kot_pos/printer');
  const printer = PrinterDevice(id: '00:11:22', name: 'Kitchen');

  void answerWith(Future<Object?> Function(MethodCall call) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, handler);
  }

  PrinterRepositoryImpl repository({
    bool bluetoothAllowed = true,
    Duration replyLimit = const Duration(seconds: 25),
  }) {
    return PrinterRepositoryImpl(
      const PrinterChannel(),
      InMemoryPrinterSettingsStore(),
      requestBluetoothAccess: () async => bluetoothAllowed,
      replyLimit: replyLimit,
    );
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('reads the printers reported by Android', () async {
    answerWith(
      (_) async => [
        {'id': '00:11:22', 'name': 'Kitchen', 'connection': 'bluetooth'},
      ],
    );

    final result = await repository().findPrinters();

    expect((result as Success<List<PrinterDevice>>).value, [printer]);
  });

  test('reads what kind of device Android reports', () async {
    answerWith(
      (_) async => [
        {
          'id': 'A',
          'name': 'Receipt',
          'connection': 'bluetooth',
          'kind': 'printer',
        },
        {
          'id': 'B',
          'name': 'Earbuds',
          'connection': 'bluetooth',
          'kind': 'other',
        },
        {'id': 'C', 'name': 'MTP-II', 'connection': 'bluetooth'},
      ],
    );

    final result = await repository().findPrinters();

    final devices = (result as Success<List<PrinterDevice>>).value;
    expect(
      [for (final device in devices) device.kind],
      [PrinterKind.printer, PrinterKind.other, PrinterKind.unidentified],
    );
  });

  test('asks for the permission when nothing can be listed', () async {
    answerWith((_) async => <Object?>[]);

    final result = await repository(bluetoothAllowed: false).findPrinters();

    expect(
      (result as Failed<List<PrinterDevice>>).failure.message,
      contains('Nearby devices'),
    );
  });

  test('sends the encoded bytes to the chosen printer', () async {
    late MethodCall received;
    answerWith((call) async {
      received = call;
      return null;
    });

    final result = await repository().printRows(printer, const [
      TicketRow('Hi'),
    ]);

    final arguments = received.arguments as Map<Object?, Object?>;
    expect(result, isA<Success<void>>());
    expect(received.method, 'print');
    expect(arguments['id'], '00:11:22');
    expect(arguments['bytes'], isA<Uint8List>());
  });

  test('opens and closes the connection through Android', () async {
    final calls = <String>[];
    answerWith((call) async {
      calls.add(call.method);
      return call.method == 'connectedPrinterId' ? printer.id : null;
    });
    final bluetooth = repository();

    await bluetooth.connect(printer);
    final isConnected = await bluetooth.isConnected(printer);
    await bluetooth.disconnect();

    expect(calls, ['connect', 'connectedPrinterId', 'disconnect']);
    expect(isConnected, isTrue);
  });

  test('reports a failed connection', () async {
    answerWith((_) async => throw PlatformException(code: 'bluetooth_off'));

    final result = await repository().connect(printer);

    expect(
      (result as Failed<void>).failure.message,
      contains('Turn on Bluetooth'),
    );
  });

  test('explains each Android printing error', () async {
    final expected = {
      'permission_denied': 'Permission',
      'bluetooth_off': 'Turn on Bluetooth',
      'printer_not_found': 'not connected',
      'io_error': 'Could not send',
    };

    for (final MapEntry(:key, :value) in expected.entries) {
      answerWith((_) async => throw PlatformException(code: key));

      final result = await repository().printRows(printer, const []);

      expect((result as Failed<void>).failure.message, contains(value));
    }
  });

  test('gives up on a printer that never answers while printing', () async {
    answerWith((_) => Completer<Object?>().future);

    final result = await repository(
      replyLimit: const Duration(milliseconds: 20),
    ).printRows(printer, const [TicketRow('Hello')]);

    expect(
      (result as Failed<void>).failure.message,
      'The printer did not answer. Check that it is on and in range.',
    );
  });

  test('gives up on a printer that never answers while connecting', () async {
    answerWith((_) => Completer<Object?>().future);

    final result = await repository(
      replyLimit: const Duration(milliseconds: 20),
    ).connect(printer);

    expect(result, isA<Failed<void>>());
  });
}
