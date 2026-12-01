import 'dart:async';

import 'package:kot_pos/core/session/token_storage.dart';

class SessionManager {
  SessionManager(this._storage);

  final TokenStorage _storage;
  final _expirations = StreamController<void>.broadcast();
  final _endings = StreamController<void>.broadcast();
  String? _token;

  String? get token => _token;

  bool get isActive => _token != null;

  Stream<void> get expirations => _expirations.stream;

  Stream<void> get endings => _endings.stream;

  Future<void> restore() async {
    _token = await _storage.read();
  }

  Future<void> start(String token) async {
    await _storage.write(token);
    _token = token;
  }

  Future<void> end() async {
    _token = null;
    await _storage.delete();
    _endings.add(null);
  }

  Future<void> expire() async {
    if (!isActive) return;
    await end();
    _expirations.add(null);
  }
}
