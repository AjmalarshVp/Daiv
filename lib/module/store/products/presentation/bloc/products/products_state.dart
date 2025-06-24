part of 'products_bloc.dart';

sealed class ProductsState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends ProductsState {}

class Products extends ProductsState {
  final ProductListModel data;

  Products({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class ProductError extends ProductsState {
  final String errorMessage;

  ProductError({required this.errorMessage});
}

class AddedToFavState extends ProductsState {}
