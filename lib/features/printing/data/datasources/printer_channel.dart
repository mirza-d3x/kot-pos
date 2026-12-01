import 'package:flutter/services.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';

class PrinterChannel {
  const PrinterChannel([
    this._channel = const MethodChannel('kot_pos/printer'),
  ]);

  final MethodChannel _channel;

  Future<List<PrinterDevice>> listPrinters() async {
    final printers = await _channel.invokeListMethod<Map<Object?, Object?>>(
      'listPrinters',
    );
    return [
      for (final printer in printers ?? const <Map<Object?, Object?>>[])
        _toDevice(printer),
    ];
  }

  Future<void> connect(String id) {
    return _channel.invokeMethod<void>('connect', {'id': id});
  }

  Future<void> disconnect() => _channel.invokeMethod<void>('disconnect');

  Future<String?> connectedPrinterId() {
    return _channel.invokeMethod<String>('connectedPrinterId');
  }

  Future<void> print(String id, Uint8List bytes) {
    return _channel.invokeMethod<void>('print', {'id': id, 'bytes': bytes});
  }

  PrinterDevice _toDevice(Map<Object?, Object?> values) {
    return PrinterDevice(
      id: values['id']! as String,
      name: values['name']! as String,
      kind:
          PrinterKind.values.asNameMap()[values['kind']] ??
          PrinterKind.unidentified,
    );
  }
}
