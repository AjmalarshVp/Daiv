part of 'category_bloc.dart';

sealed class CategoryEvent {
  const CategoryEvent();
}

class GetCategories extends CategoryEvent {}
