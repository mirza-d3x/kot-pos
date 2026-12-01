import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/session/session_manager.dart';

import '../../helpers/in_memory_token_storage.dart';

void main() {
  late InMemoryTokenStorage storage;
  late SessionManager session;

  setUp(() {
    storage = InMemoryTokenStorage();
    session = SessionManager(storage);
  });

  test('restores a saved token after an app restart', () async {
    storage.token = 'saved';

    await session.restore();

    expect(session.token, 'saved');
    expect(session.isActive, isTrue);
  });

  test('starting a session saves the token', () async {
    await session.start('fresh');

    expect(session.token, 'fresh');
    expect(storage.token, 'fresh');
  });

  test('ending a session removes the token', () async {
    await session.start('fresh');

    await session.end();

    expect(session.isActive, isFalse);
    expect(storage.token, isNull);
  });

  test('announces expiry once even if many requests fail together', () async {
    await session.start('fresh');
    var announcements = 0;
    final subscription = session.expirations.listen((_) => announcements++);

    await Future.wait([session.expire(), session.expire(), session.expire()]);
    await pumpEventQueue();

    expect(announcements, 1);
    expect(session.isActive, isFalse);
    await subscription.cancel();
  });

  test('announces when a session ends so saved data can be dropped', () async {
    await session.start('fresh');
    var endings = 0;
    session.endings.listen((_) => endings++);

    await session.end();
    await Future<void>.delayed(Duration.zero);

    expect(endings, 1);
  });
}
