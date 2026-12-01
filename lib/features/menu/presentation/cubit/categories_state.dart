part of 'categories_cubit.dart';

class CategoriesState extends Equatable {
  const CategoriesState({
    this.categories = const [],
    this.selectedId,
    this.isLoaded = false,
    this.isRefreshing = false,
    this.errorMessage,
  });

  final List<Category> categories;
  final int? selectedId;
  final bool isLoaded;
  final bool isRefreshing;
  final String? errorMessage;

  Category? get selectedCategory {
    return categories
        .where((category) => category.id == selectedId)
        .firstOrNull;
  }

  CategoriesState copyWith({
    List<Category>? categories,
    int? selectedId,
    bool? isLoaded,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CategoriesState(
      categories: categories ?? this.categories,
      selectedId: selectedId ?? this.selectedId,
      isLoaded: isLoaded ?? this.isLoaded,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    categories,
    selectedId,
    isLoaded,
    isRefreshing,
    errorMessage,
  ];
}
