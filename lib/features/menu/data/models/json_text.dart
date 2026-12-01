String textOf(Object? value) => value is String ? value.trim() : '';

String? optionalTextOf(Object? value) {
  final text = textOf(value);
  return text.isEmpty ? null : text;
}
