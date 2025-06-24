part of 'cart_bloc.dart';

sealed class CartState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitialState extends CartState {}

class Cart extends CartState {
  final CartModel data;

  Cart({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}

class CartError extends CartState {
  final String errorMessage;

  CartError({required this.errorMessage});
}

// class UpdateProductPriceState extends CartState {
//   final int totalPrice;
//
//   UpdateProductPriceState({required this.totalPrice});
// }
