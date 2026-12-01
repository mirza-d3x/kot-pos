import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef ScriptedReply = ResponseBody Function(RequestOptions options);

class ScriptedHttpAdapter implements HttpClientAdapter {
  ScriptedHttpAdapter(this._replies);

  final List<ScriptedReply> _replies;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final index = requests.length - 1;
    final reply =
        _replies[index < _replies.length ? index : _replies.length - 1];
    return reply(options);
  }

  @override
  void close({bool force = false}) {}
}

ScriptedReply respondWith(int statusCode, [String body = '{}']) {
  return (_) => ResponseBody.fromString(
    body,
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

ScriptedReply failToConnect() {
  return (options) => throw DioException.connectionError(
    requestOptions: options,
    reason: 'offline',
  );
}
