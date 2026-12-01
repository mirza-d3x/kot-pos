import 'package:dio/dio.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/network/failure_mapper.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/order/data/models/order_request.dart';
import 'package:kot_pos/features/order/data/models/order_response.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';
import 'package:kot_pos/features/order/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._dio);

  final Dio _dio;

  @override
  Future<Result<OrderReceipt>> submit(Cart cart, DateTime placedAt) async {
    try {
      final response = await _dio.post<Object?>(
        '/menu/order',
        data: OrderRequest(cart: cart, placedAt: placedAt).toJson(),
      );
      return _read(OrderResponse(response.data));
    } on DioException catch (error) {
      return Failed(_failureOf(error));
    }
  }

  Result<OrderReceipt> _read(OrderResponse response) {
    if (response.isRejected) {
      return Failed(
        ServerFailure(response.message ?? 'The order was rejected.'),
      );
    }
    return Success(
      OrderReceipt(
        message: response.message ?? 'Order sent to the kitchen.',
        reference: response.reference,
      ),
    );
  }

  Failure _failureOf(DioException error) {
    switch (error.type) {
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.unknown:
        return const UnconfirmedOrderFailure();
      case DioExceptionType.badResponse when error.response?.statusCode != 401:
        final reply = OrderResponse(error.response?.data).message;
        return reply == null ? error.toFailure() : ServerFailure(reply);
      default:
        return error.toFailure();
    }
  }
}
