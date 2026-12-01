import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';

part 'printer_state.dart';

class PrinterCubit extends Cubit<PrinterState> {
  PrinterCubit(this._repository) : super(const PrinterState());

  final PrinterRepository _repository;

  Future<void> load() async {
    final settings = await _repository.readSettings();
    final device = settings.device;
    final isConnected = device != null && await _repository.isConnected(device);
    if (isClosed) return;
    emit(
      state.copyWith(
        settings: settings,
        connection: isConnected
            ? PrinterConnectionStatus.connected
            : PrinterConnectionStatus.disconnected,
        isSearching: true,
      ),
    );
    await search();
  }

  Future<void> search() async {
    emit(state.copyWith(isSearching: true));
    final result = await _repository.findPrinters();
    if (isClosed) return;
    emit(switch (result) {
      Success(:final value) => state.copyWith(
        printers: value,
        isSearching: false,
      ),
      Failed(:final failure) => state.copyWith(
        printers: const [],
        isSearching: false,
        errorMessage: failure.message,
      ),
    });
  }

  void showAllDevices({required bool isShown}) {
    emit(
      state.copyWith(
        showsAllDevices: isShown,
        errorMessage: state.errorMessage,
      ),
    );
  }

  Future<void> connect(PrinterDevice device) async {
    if (state.connection == PrinterConnectionStatus.connecting) return;

    final settings = PrinterSettings(
      device: device,
      paperWidth: state.settings.paperWidth,
    );
    await _repository.saveSettings(settings);
    if (isClosed) return;
    emit(
      state.copyWith(
        settings: settings,
        connection: PrinterConnectionStatus.connecting,
      ),
    );

    final result = await _repository.connect(device);
    if (isClosed) return;
    emit(switch (result) {
      Success() => state.copyWith(
        connection: PrinterConnectionStatus.connected,
      ),
      Failed(:final failure) => state.copyWith(
        connection: PrinterConnectionStatus.disconnected,
        errorMessage: failure.message,
      ),
    });
  }

  Future<void> disconnect() async {
    await _repository.disconnect();
    await _save(
      PrinterSettings(
        paperWidth: state.settings.paperWidth,
        allowsAutomaticChoice: false,
      ),
    );
    if (isClosed) return;
    emit(state.copyWith(connection: PrinterConnectionStatus.disconnected));
  }

  Future<void> selectPaperWidth(PaperWidth paperWidth) {
    return _save(
      PrinterSettings(
        device: state.settings.device,
        paperWidth: paperWidth,
        allowsAutomaticChoice: state.settings.allowsAutomaticChoice,
      ),
    );
  }

  Future<void> _save(PrinterSettings settings) async {
    await _repository.saveSettings(settings);
    if (isClosed) return;
    emit(state.copyWith(settings: settings));
  }
}
