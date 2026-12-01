import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/presentation/bloc/products_bloc.dart';

import '../../../helpers/fake_menu_repository.dart';

void main() {
  late FakeMenuRepository repository;

  ProductsBloc build() => ProductsBloc(repository, categoryId: 1);

  setUp(() => repository = FakeMenuRepository());

  test('starts with the products remembered from an earlier visit', () {
    repository.rememberedInCategory = repository.products;

    final bloc = build();

    expect(
      bloc.state,
      ProductsState(products: repository.products, isLoaded: true),
    );
  });

  test('starts without products when nothing is remembered', () {
    expect(build().state, const ProductsState());
  });

  blocTest<ProductsBloc, ProductsState>(
    'shows saved products at once',
    build: build,
    act: (bloc) => bloc.add(const ProductsQueryChanged('')),
    expect: () => [
      ProductsState(products: repository.products, isLoaded: true),
    ],
  );

  blocTest<ProductsBloc, ProductsState>(
    'searches only for the last text typed',
    build: build,
    act: (bloc) => bloc
      ..add(const ProductsQueryChanged('t'))
      ..add(const ProductsQueryChanged('te'))
      ..add(const ProductsQueryChanged('tea')),
    wait: const Duration(milliseconds: 400),
    verify: (_) => expect(repository.queries, ['tea']),
  );

  blocTest<ProductsBloc, ProductsState>(
    'refreshes once while a refresh is running',
    setUp: () => repository.refreshDelay = const Duration(milliseconds: 50),
    build: build,
    act: (bloc) => bloc
      ..add(const ProductsRefreshRequested())
      ..add(const ProductsRefreshRequested()),
    wait: const Duration(milliseconds: 150),
    expect: () => const [ProductsState(isRefreshing: true), ProductsState()],
    verify: (_) => expect(repository.productRefreshes, 1),
  );

  blocTest<ProductsBloc, ProductsState>(
    'explains a failed refresh',
    setUp: () => repository.refreshResult = const Failed(TimeoutFailure()),
    build: build,
    act: (bloc) => bloc.add(const ProductsRefreshRequested()),
    expect: () => [
      const ProductsState(isRefreshing: true),
      ProductsState(errorMessage: const TimeoutFailure().message),
    ],
  );

  blocTest<ProductsBloc, ProductsState>(
    'passes on whether the refresh must reach the server',
    build: build,
    act: (bloc) async {
      bloc.add(const ProductsRefreshRequested(force: false));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      bloc.add(const ProductsRefreshRequested());
    },
    wait: const Duration(milliseconds: 60),
    verify: (_) => expect(repository.forcedRefreshes, [false, true]),
  );
}
