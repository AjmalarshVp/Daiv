part of 'product_details_bloc.dart';

sealed class ProductDetailsEvent {
  const ProductDetailsEvent();
}

class GetProductDetails extends ProductDetailsEvent {
  final int productId;
  final String productType;

  GetProductDetails({required this.productId, required this.productType});
}
