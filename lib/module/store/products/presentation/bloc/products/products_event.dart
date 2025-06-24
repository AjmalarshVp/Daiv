part of 'products_bloc.dart';

sealed class ProductsEvent {
  const ProductsEvent();
}

class GetProductsByCategory extends ProductsEvent {
  final int categoryId;
  final bool isProduct;
  final String? sortBy;
  Map<String, dynamic>? queryParameters;

  GetProductsByCategory(
      {required this.categoryId,
      required this.isProduct,
      this.sortBy,
      this.queryParameters});
}

class GetProductsBySubCategory extends ProductsEvent {
  final int subCategoryId;
  final int categoryId;
  final String? sortBy;
  Map<String, dynamic>? queryParameters;

  GetProductsBySubCategory(
      {required this.subCategoryId,
      required this.categoryId,
      this.sortBy,
      this.queryParameters});
}

class SortProductsEvent extends ProductsEvent {
  final ProductListModel data;
  final String sortBy;

  SortProductsEvent({required this.data, required this.sortBy});
}

class AddToFav extends ProductsEvent {
  final String productType;
  final int productId;

  AddToFav({required this.productId, required this.productType});
}
