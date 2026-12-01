import 'package:equatable/equatable.dart';

enum PrinterKind { printer, unidentified, other }

class PrinterDevice extends Equatable {
  const PrinterDevice({
    required this.id,
    required this.name,
    this.kind = PrinterKind.unidentified,
  });

  final String id;
  final String name;
  final PrinterKind kind;

  bool isSameDevice(PrinterDevice? other) => other?.id == id;

  @override
  List<Object?> get props => [id, name, kind];
}
