part of 'sub_category_bloc.dart';

sealed class SubCategoryState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends SubCategoryState {}

class SubCategories extends SubCategoryState {
  final SubCategoriesModel data;

  SubCategories({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class Error extends SubCategoryState {
  final String errorMessage;

  Error({required this.errorMessage});
}
