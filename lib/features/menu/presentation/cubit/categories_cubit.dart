import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/features/menu/domain/entities/category.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._repository)
    : super(_initialState(_repository.rememberedCategories()));

  static CategoriesState _initialState(List<Category>? remembered) {
    if (remembered == null) return const CategoriesState();
    return CategoriesState(
      categories: remembered,
      selectedId: remembered.firstOrNull?.id,
      isLoaded: true,
    );
  }

  final MenuRepository _repository;
  StreamSubscription<List<Category>>? _categories;

  Future<void> load() {
    _categories ??= _repository.watchCategories().listen(_show);
    return refresh(force: false);
  }

  Future<void> refresh({bool force = true}) async {
    emit(state.copyWith(isRefreshing: true, clearError: true));
    final result = await _repository.refreshCategories(force: force);
    if (isClosed) return;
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

  void select(int categoryId) => emit(state.copyWith(selectedId: categoryId));

  void _show(List<Category> categories) {
    final isSelectionValid = categories.any(
      (category) => category.id == state.selectedId,
    );
    emit(
      state.copyWith(
        categories: categories,
        isLoaded: true,
        selectedId: isSelectionValid
            ? state.selectedId
            : categories.firstOrNull?.id,
      ),
    );
  }

  @override
  Future<void> close() async {
    await _categories?.cancel();
    return super.close();
  }
}
