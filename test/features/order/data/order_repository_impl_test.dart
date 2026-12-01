import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/data/repositories/order_repository_impl.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';

import '../../../helpers/cart_lines.dart';
import '../../../helpers/scripted_http_adapter.dart';

void main() {
  final cart = const Cart().add(cartLine());
  final placedAt = DateTime(2026, 12, 2, 10);
  late ScriptedHttpAdapter adapter;

  Future<Result<OrderReceipt>> submit(ScriptedReply reply) {
    adapter = ScriptedHttpAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
      ..httpClientAdapter = adapter;
    return OrderRepositoryImpl(dio).submit(cart, placedAt);
  }

  OrderReceipt receiptOf(Result<OrderReceipt> result) {
    return (result as Success<OrderReceipt>).value;
  }

  Failure failureOf(Result<OrderReceipt> result) {
    return (result as Failed<OrderReceipt>).failure;
  }

  ScriptedReply failWith(DioExceptionType type) {
    return (options) => throw DioException(requestOptions: options, type: type);
  }

  test('posts the order to the order endpoint', () async {
    await submit(respondWith(200));

    expect(adapter.requests.single.method, 'POST');
    expect(adapter.requests.single.path, '/menu/order');
  });

  test('shows the message and order number sent by the server', () async {
    final result = await submit(
      respondWith(200, '{"message": "KOT saved", "orderNo": 42}'),
    );

    expect(receiptOf(result).message, 'KOT saved');
    expect(receiptOf(result).reference, '42');
  });

  test('reads the order number from inside the data envelope', () async {
    final result = await submit(
      respondWith(200, '{"message": "Saved", "data": {"orderNo": "K-7"}}'),
    );

    expect(receiptOf(result).reference, 'K-7');
  });

  test('lists the server errors under its message', () async {
    final result = await submit(
      respondWith(
        200,
        '{"isSuccess": false, "message": "Failed", "errors": ["No shift"]}',
      ),
    );

    expect(failureOf(result).message, 'Failed\nNo shift');
  });

  test('shows the whole response when it has no message', () async {
    final result = await submit(respondWith(200, '{"id": 9}'));

    expect(receiptOf(result).message, contains('"id": 9'));
    expect(receiptOf(result).reference, isNull);
  });

  test('treats an unsuccessful reply as a failure', () async {
    final result = await submit(
      respondWith(200, '{"isSuccess": false, "message": "Day closed"}'),
    );

    expect(failureOf(result).message, 'Day closed');
  });

  test('shows the server reply when the request is rejected', () async {
    final result = await submit(respondWith(400, '{"title": "Invalid unit"}'));

    expect(failureOf(result).message, contains('Invalid unit'));
  });

  test('warns that the order may exist when the reply times out', () async {
    final result = await submit(failWith(DioExceptionType.receiveTimeout));

    expect(failureOf(result), isA<UnconfirmedOrderFailure>());
  });

  test('reports no connection when nothing was sent', () async {
    final result = await submit(failToConnect());

    expect(failureOf(result), isA<NetworkFailure>());
  });
}
