import 'package:equatable/equatable.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';

enum PaperWidth {
  mm58(32),
  mm80(48);

  const PaperWidth(this.charactersPerLine);

  final int charactersPerLine;
}

class PrinterSettings extends Equatable {
  const PrinterSettings({
    this.device,
    this.paperWidth = PaperWidth.mm80,
    this.allowsAutomaticChoice = true,
  });

  final PrinterDevice? device;
  final PaperWidth paperWidth;
  final bool allowsAutomaticChoice;

  @override
  List<Object?> get props => [device, paperWidth, allowsAutomaticChoice];
}
