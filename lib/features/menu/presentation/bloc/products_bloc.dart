import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  ProductsBloc(this._repository, {required this.categoryId})
    : super(_initialState(_repository.rememberedProducts(categoryId))) {
    on<ProductsQueryChanged>(_onQueryChanged, transformer: restartable());
    on<ProductsRefreshRequested>(_onRefreshRequested, transformer: droppable());
  }

  static ProductsState _initialState(List<Product>? remembered) {
    if (remembered == null) return const ProductsState();
    return ProductsState(products: remembered, isLoaded: true);
  }

  static const _typingPause = Duration(milliseconds: 300);

  final MenuRepository _repository;
  final int categoryId;

  Future<void> _onQueryChanged(
    ProductsQueryChanged event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.query.isNotEmpty) await Future<void>.delayed(_typingPause);
    if (emit.isDone) return;

    await emit.forEach(
      _repository.watchProducts(categoryId, query: event.query),
      onData: (products) => state.copyWith(products: products, isLoaded: true),
    );
  }

  Future<void> _onRefreshRequested(
    ProductsRefreshRequested event,
    Emitter<ProductsState> emit,
  ) async {
    emit(state.copyWith(isRefreshing: true, clearError: true));
    final result = await _repository.refreshProducts(
      categoryId,
      force: event.force,
    );
    emit(
      state.copyWith(
        isRefreshing: false,
        errorMessage: switch (result) {
          Success() => null,
          Failed(:final failure) => failure.message,
        },
      ),
    );
  }
}
