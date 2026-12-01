import 'dart:ui';

const _namedColors = {
  'red': Color(0xFFC62828),
  'blue': Color(0xFF1565C0),
  'green': Color(0xFF2E7D32),
  'yellow': Color(0xFFF9A825),
  'orange': Color(0xFFEF6C00),
};

final _hexPattern = RegExp(r'^#([0-9a-fA-F]{6})$');

Color? parseColorCode(String code) {
  final hex = _hexPattern.firstMatch(code.trim())?[1];
  if (hex != null) return Color(0xFF000000 | int.parse(hex, radix: 16));
  return _namedColors[code.trim().toLowerCase()];
}
