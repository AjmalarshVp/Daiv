import 'package:daiv/module/store/sort_and_filter/domain/repositories/sort_and_filter_api.dart';
import 'package:daiv/module/store/sort_and_filter/presentation/widgets/product_sort_widget.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/model/filter_categories_model.dart';
import 'dart:developer' as dev;
part 'sort_and_filter_event.dart';
part 'sort_and_filter_state.dart';

class SortAndFilterBloc extends Bloc<SortAndFilterEvent, SortAndFilterState> {
final  SortAndFilterApi sortAndFilterApi;
  SortAndFilterBloc({required this.sortAndFilterApi}) : super(InitialState()) {
    on<ApplyFilters>(_applyFilters);
    on<GetFilters>(_getFilters);
    on<ClearFilters>(_clearFilters);
    on<GetFilterCategories>(_getFiltersCategories);
  }

  SortByEnum? selectedSortBy;
  double selectedMin = 500;
  double selectedMax = 12000;
  int selectedDiscount = 0;

  void _applyFilters(
      ApplyFilters event, Emitter<SortAndFilterState> emit) async {
    try {
      selectedSortBy = event.selectedSortBy;
      selectedMin = event.selectedMin;
      selectedMax = event.selectedMax;
      selectedDiscount = event.selectedDiscount;

      int count = 0;
      if (selectedSortBy != null) count++;
      if (selectedMin != 500 || selectedMax != 12000) {
        count++;
      }
      if (selectedDiscount != 0) count++;

      emit(Filters(
          count: count,
          selectedSortBy: selectedSortBy,
          selectedMin: selectedMin,
          selectedMax: selectedMax,
          selectedDiscount: selectedDiscount));
    } catch (e) {
      emit(FilterError(errorMessage: ''));
    }
  }

  void _getFilters(GetFilters event, Emitter<SortAndFilterState> emit) async {
    try {
      int count = 0;
      if (selectedSortBy != null) count++;
      if (selectedMin != 500 || selectedMax != 12000) {
        count++;
      }
      if (selectedDiscount != 0) count++;

      emit(Filters(
          count: count,
          selectedSortBy: selectedSortBy,
          selectedMin: selectedMin,
          selectedMax: selectedMax,
          selectedDiscount: selectedDiscount));
    } catch (e) {
      emit(FilterError(errorMessage: ''));
    }
  }

  void _clearFilters(
      ClearFilters event, Emitter<SortAndFilterState> emit) async {
    try {
      selectedSortBy = null;
      selectedMin = 500;
      selectedMax = 12000;
      selectedDiscount = 0;

      emit(Filters(
          count: 0,
          selectedSortBy: selectedSortBy,
          selectedMin: selectedMin,
          selectedMax: selectedMax,
          selectedDiscount: selectedDiscount));
    } catch (e) {
      emit(FilterError(errorMessage: ''));
    }
  }

  void _getFiltersCategories(GetFilterCategories event, Emitter<SortAndFilterState> emit) async {
    try {
      FilterCategoriesModel response=  await sortAndFilterApi.getFilterCategories();
      emit(FilterSubCategories(categories: response.categories ?? []));
      // dev.log("_getFiltersCategories :"+response.categories!.toList().toString());
    } catch (e) {
      emit(FilterError(errorMessage: ''));
    }
  }
}
