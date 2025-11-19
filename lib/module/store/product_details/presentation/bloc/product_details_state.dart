part of 'product_details_bloc.dart';

sealed class ProductDetailsState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends ProductDetailsState {}

class ProductDetails extends ProductDetailsState {
  final ProductDetailsModel details;
  final bool showOff;
  final String off;
  final List<String> images;
  final bool isFav;

  ProductDetails(
      {required this.details,
      required this.showOff,
      required this.off,
      required this.images,
      required this.isFav});
}

class ProductDetailsError extends ProductDetailsState {
  final String errorMessage;

  ProductDetailsError({required this.errorMessage});
}
class DetailsLoading extends ProductDetailsState {}