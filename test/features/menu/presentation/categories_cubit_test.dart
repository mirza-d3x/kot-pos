import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';

import '../../../helpers/fake_menu_repository.dart';

void main() {
  late FakeMenuRepository repository;

  setUp(() => repository = FakeMenuRepository());

  test('starts with the categories remembered from an earlier visit', () {
    repository.remembered = repository.categories;

    final cubit = CategoriesCubit(repository);

    expect(cubit.state.categories, repository.categories);
    expect(cubit.state.selectedId, repository.categories.first.id);
    expect(cubit.state.isLoaded, isTrue);
  });

  blocTest<CategoriesCubit, CategoriesState>(
    'shows saved categories and selects the first one',
    build: () => CategoriesCubit(repository),
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.categories, repository.categories);
      expect(cubit.state.selectedId, repository.categories.first.id);
      expect(cubit.state.isLoaded, isTrue);
      expect(cubit.state.isRefreshing, isFalse);
    },
  );

  blocTest<CategoriesCubit, CategoriesState>(
    'keeps the chosen category',
    build: () => CategoriesCubit(repository),
    act: (cubit) async {
      await cubit.load();
      cubit.select(2);
    },
    verify: (cubit) => expect(cubit.state.selectedId, 2),
  );

  blocTest<CategoriesCubit, CategoriesState>(
    'explains a failed refresh and still shows saved categories',
    setUp: () => repository.refreshResult = const Failed(NetworkFailure()),
    build: () => CategoriesCubit(repository),
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.categories, isNotEmpty);
      expect(cubit.state.errorMessage, const NetworkFailure().message);
    },
  );
}
