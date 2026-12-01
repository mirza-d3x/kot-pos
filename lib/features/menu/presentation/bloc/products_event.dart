part of 'products_bloc.dart';

sealed class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object?> get props => [];
}

final class ProductsQueryChanged extends ProductsEvent {
  const ProductsQueryChanged(this.query);

  final String query;

  @override
  List<Object?> get props => [query];
}

final class ProductsRefreshRequested extends ProductsEvent {
  const ProductsRefreshRequested({this.force = true});

  final bool force;

  @override
  List<Object?> get props => [force];
}
