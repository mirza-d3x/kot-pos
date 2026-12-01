part of 'printer_cubit.dart';

enum PrinterConnectionStatus { disconnected, connecting, connected }

class PrinterState extends Equatable {
  const PrinterState({
    this.settings = const PrinterSettings(),
    this.printers = const [],
    this.connection = PrinterConnectionStatus.disconnected,
    this.isSearching = false,
    this.showsAllDevices = false,
    this.errorMessage,
  });

  final PrinterSettings settings;
  final List<PrinterDevice> printers;
  final PrinterConnectionStatus connection;
  final bool isSearching;
  final bool showsAllDevices;
  final String? errorMessage;

  List<PrinterDevice> get visiblePrinters {
    return [
      for (final kind in PrinterKind.values)
        ...printers.where(
          (device) => device.kind == kind && _isVisible(device),
        ),
    ];
  }

  int get hiddenDeviceCount => printers.length - visiblePrinters.length;

  bool _isVisible(PrinterDevice device) {
    return showsAllDevices ||
        device.kind != PrinterKind.other ||
        device.isSameDevice(settings.device);
  }

  PrinterState copyWith({
    PrinterSettings? settings,
    List<PrinterDevice>? printers,
    PrinterConnectionStatus? connection,
    bool? isSearching,
    bool? showsAllDevices,
    String? errorMessage,
  }) {
    return PrinterState(
      settings: settings ?? this.settings,
      printers: printers ?? this.printers,
      connection: connection ?? this.connection,
      isSearching: isSearching ?? this.isSearching,
      showsAllDevices: showsAllDevices ?? this.showsAllDevices,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    settings,
    printers,
    connection,
    isSearching,
    showsAllDevices,
    errorMessage,
  ];
}
