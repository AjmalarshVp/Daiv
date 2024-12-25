part of 'product_details_bloc.dart';

sealed class ProductDetailsState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends ProductDetailsState {}

class ProductDetails extends ProductDetailsState {
  final ProductDetailsModel details;
  final int selectedVariantId;
  final num discountedPrice;
  final num price;
  final num discount;
  final bool showOff;
  final String off;
  final List<String> images;

  ProductDetails(
      {required this.details,
      required this.selectedVariantId,
      required this.discountedPrice,
      required this.price,
      required this.discount,
      required this.showOff,
      required this.off,
      required this.images});

  @override
  List<Object> get props => [selectedVariantId];
}

class ProductDetailsError extends ProductDetailsState {
  final String errorMessage;

  ProductDetailsError({required this.errorMessage});
}
