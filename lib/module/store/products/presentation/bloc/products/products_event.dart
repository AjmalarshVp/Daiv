part of 'products_bloc.dart';

sealed class ProductsEvent {
  const ProductsEvent();
}

class GetProductsByCategory extends ProductsEvent {
  final int categoryId;

  GetProductsByCategory({required this.categoryId});
}

class GetProductsBySubCategory extends ProductsEvent {
  final int subCategoryId;

  GetProductsBySubCategory({required this.subCategoryId});
}
