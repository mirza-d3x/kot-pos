import 'dart:convert';

class OrderResponse {
  const OrderResponse(this._body);

  static const _messageKeys = ['message', 'title'];
  static const _referenceKeys = ['orderNo', 'voucherNo', 'kotNo'];

  final Object? _body;

  bool get isRejected {
    final body = _body;
    return body is Map<String, Object?> &&
        (body['isSuccess'] == false || body['success'] == false);
  }

  String? get message {
    final body = _body;
    if (body == null || body == '') return null;
    if (body is String) return body;

    final summary = _firstValue(body, _messageKeys);
    if (summary == null) {
      return const JsonEncoder.withIndent('  ').convert(body);
    }
    return [summary, ..._errors].join('\n');
  }

  String? get reference {
    return switch (_body) {
      {'data': final Object data} =>
        _firstValue(data, _referenceKeys) ?? _firstValue(_body, _referenceKeys),
      _ => _firstValue(_body, _referenceKeys),
    };
  }

  Iterable<String> get _errors => switch (_body) {
    {'errors': final List<Object?> errors} => errors.map((error) => '$error'),
    _ => const [],
  };

  String? _firstValue(Object? source, List<String> keys) {
    if (source is! Map<String, Object?>) return null;
    for (final key in keys) {
      final value = source[key]?.toString();
      if (value != null && value.isNotEmpty) return value;
    }
    return null;
  }
}
