part of 'products_bloc.dart';

sealed class ProductsEvent {
  const ProductsEvent();
}

class GetProductsByCategory extends ProductsEvent {
  final int categoryId;
  final bool isProduct;

  GetProductsByCategory({required this.categoryId, required this.isProduct});
}

class GetProductsBySubCategory extends ProductsEvent {
  final int subCategoryId;
  final int categoryId;

  GetProductsBySubCategory(
      {required this.subCategoryId, required this.categoryId});
}
