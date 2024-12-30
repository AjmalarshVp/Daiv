part of 'sub_category_bloc.dart';

sealed class SubCategoryEvent {
  const SubCategoryEvent();
}

class GetSubCategories extends SubCategoryEvent {
  final int categoryId;

  GetSubCategories({required this.categoryId});
}
