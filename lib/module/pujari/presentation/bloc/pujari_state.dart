part of 'pujari_bloc.dart';

sealed class PujariState extends Equatable {
  @override
  List<Object> get props => [];
}

class PujariInitial extends PujariState {}

class PujariCategoryState extends PujariState {
  List<Response> data;
  PujariCategoryState({required this.data});
}

class PujariSubCategoryState extends PujariState {
  List<SubCategoryResponse> data;
  PujariSubCategoryState({required this.data});
}

class SubCategoryDetailState extends PujariState {
  CategoryDetailModel data;
  SubCategoryDetailState({required this.data});
}

class OptionsState extends PujariState {
  OptionsModel data;
  OptionsState({required this.data});
}

class FilteredPujariState extends PujariState {
  List<PujariContent> data;
  FilteredPujariState({required this.data});
}
