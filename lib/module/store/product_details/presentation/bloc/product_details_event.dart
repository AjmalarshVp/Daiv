part of 'product_details_bloc.dart';

sealed class ProductDetailsEvent {
  const ProductDetailsEvent();
}

class GetProductDetails extends ProductDetailsEvent {
  final int productId;

  GetProductDetails({required this.productId});
}
