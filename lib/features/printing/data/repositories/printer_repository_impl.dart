import 'dart:async';

import 'package:flutter/services.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/data/datasources/printer_channel.dart';
import 'package:kot_pos/features/printing/data/datasources/printer_settings_store.dart';
import 'package:kot_pos/features/printing/data/encoders/esc_pos_encoder.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/entities/ticket_row.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';

class PrinterRepositoryImpl implements PrinterRepository {
  const PrinterRepositoryImpl(
    this._channel,
    this._settingsStore, {
    required this._requestBluetoothAccess,
    this._encoder = const EscPosEncoder(),
    this._replyLimit = const Duration(seconds: 25),
  });

  final PrinterChannel _channel;
  final PrinterSettingsStore _settingsStore;
  final Future<bool> Function() _requestBluetoothAccess;
  final EscPosEncoder _encoder;
  final Duration _replyLimit;

  @override
  Future<Result<List<PrinterDevice>>> findPrinters() async {
    final isBluetoothAllowed = await _requestBluetoothAccess();
    try {
      final printers = await _channel.listPrinters();
      if (printers.isEmpty && !isBluetoothAllowed) {
        return const Failed(
          PrinterFailure(
            'Allow the Nearby devices permission to see Bluetooth printers.',
          ),
        );
      }
      return Success(printers);
    } on PlatformException catch (error) {
      return Failed(_toFailure(error));
    }
  }

  @override
  Future<PrinterSettings> readSettings() => _settingsStore.read();

  @override
  Future<void> saveSettings(PrinterSettings settings) {
    return _settingsStore.write(settings);
  }

  @override
  Future<Result<void>> connect(PrinterDevice device) {
    return _perform(
      () => _channel.connect(device.id),
      fallback: 'Could not connect to the printer. Check that it is on.',
    );
  }

  @override
  Future<void> disconnect() => _channel.disconnect();

  @override
  Future<bool> isConnected(PrinterDevice device) async {
    return await _channel.connectedPrinterId() == device.id;
  }

  @override
  Future<Result<void>> printRows(PrinterDevice device, List<TicketRow> rows) {
    return _perform(
      () => _channel.print(device.id, _encoder.encode(rows)),
      fallback: 'Could not send the ticket to the printer.',
    );
  }

  Future<Result<void>> _perform(
    Future<void> Function() action, {
    required String fallback,
  }) async {
    try {
      await action().timeout(_replyLimit);
      return const Success(null);
    } on PlatformException catch (error) {
      return Failed(_toFailure(error, fallback: fallback));
    } on TimeoutException {
      return const Failed(
        PrinterFailure(
          'The printer did not answer. Check that it is on and in range.',
        ),
      );
    }
  }

  PrinterFailure _toFailure(
    PlatformException error, {
    String fallback = 'Could not search for printers.',
  }) {
    return PrinterFailure(switch (error.code) {
      'permission_denied' => 'Permission to use the printer was denied.',
      'bluetooth_off' => 'Turn on Bluetooth and try again.',
      'printer_not_found' => 'The printer is not connected.',
      _ => fallback,
    });
  }
}
