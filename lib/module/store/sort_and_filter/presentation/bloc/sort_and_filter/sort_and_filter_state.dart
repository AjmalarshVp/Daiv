part of 'sort_and_filter_bloc.dart';

sealed class SortAndFilterState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends SortAndFilterState {}

class Filters extends SortAndFilterState {
  final int count;
  final SortByEnum? selectedSortBy;
  final double selectedMin;
  final double selectedMax;
  final int selectedDiscount;

  Filters({
    required this.count,
    required this.selectedSortBy,
    required this.selectedMin,
    required this.selectedMax,
    required this.selectedDiscount,
  });

  @override
  List<Object> get props => [count];
}

class FilterSubCategories extends SortAndFilterState{
  final List<Categories> categories;
  FilterSubCategories({required this.categories});
}

class FilterError extends SortAndFilterState {
  final String errorMessage;

  FilterError({required this.errorMessage});
}
