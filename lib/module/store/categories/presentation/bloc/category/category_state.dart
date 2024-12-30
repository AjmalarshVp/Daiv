part of 'category_bloc.dart';

sealed class CategoryState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends CategoryState {}

class Categories extends CategoryState {
  final CategoriesModel data;

  Categories({required this.data});
}

class Error extends CategoryState {
  final String errorMessage;

  Error({required this.errorMessage});
}
