part of 'products_bloc.dart';

class ProductsState extends Equatable {
  const ProductsState({
    this.products = const [],
    this.isLoaded = false,
    this.isRefreshing = false,
    this.errorMessage,
  });

  final List<Product> products;
  final bool isLoaded;
  final bool isRefreshing;
  final String? errorMessage;

  ProductsState copyWith({
    List<Product>? products,
    bool? isLoaded,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductsState(
      products: products ?? this.products,
      isLoaded: isLoaded ?? this.isLoaded,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [products, isLoaded, isRefreshing, errorMessage];
}
