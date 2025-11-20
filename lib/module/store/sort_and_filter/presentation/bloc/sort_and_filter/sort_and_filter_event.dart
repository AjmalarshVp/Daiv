part of 'sort_and_filter_bloc.dart';

sealed class SortAndFilterEvent {
  const SortAndFilterEvent();
}

class ApplyFilters extends SortAndFilterEvent {
  final SortByEnum? selectedSortBy;
  final double selectedMin;
  final double selectedMax;
  final int selectedDiscount;
  ApplyFilters({
    required this.selectedSortBy,
    required this.selectedMin,
    required this.selectedMax,
    required this.selectedDiscount,
  });
}

class GetFilters extends SortAndFilterEvent {
  GetFilters();
}

class ClearFilters extends SortAndFilterEvent {
  ClearFilters();
}

class GetFilterCategories extends SortAndFilterEvent {
  GetFilterCategories();
}