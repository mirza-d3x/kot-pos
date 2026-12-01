import 'dart:async';

import 'package:material_ui/material_ui.dart';

class HoldRepeatButton extends StatefulWidget {
  const HoldRepeatButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.canRepeat = true,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool canRepeat;

  @override
  State<HoldRepeatButton> createState() => _HoldRepeatButtonState();
}

class _HoldRepeatButtonState extends State<HoldRepeatButton> {
  static const _repeatEvery = Duration(milliseconds: 100);

  Timer? _timer;

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  void _start() {
    _repeat();
    _timer = Timer.periodic(_repeatEvery, (_) => _repeat());
  }

  void _repeat() {
    if (widget.canRepeat) widget.onPressed();
  }

  void _stop() => _timer?.cancel();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => _start(),
      onLongPressEnd: (_) => _stop(),
      onLongPressCancel: _stop,
      child: IconButton.outlined(
        onPressed: widget.onPressed,
        icon: Icon(widget.icon, semanticLabel: widget.label),
      ),
    );
  }
}
