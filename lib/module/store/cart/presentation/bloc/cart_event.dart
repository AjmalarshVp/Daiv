part of 'cart_bloc.dart';

sealed class CartEvent {
  const CartEvent();
}

class AddToCart extends CartEvent {
  final int quantity;
  final int productId;
  final String productType;

  AddToCart(
      {required this.quantity,
      required this.productId,
      required this.productType});
}

class GetCart extends CartEvent {}

class IncrementCartQuantity extends CartEvent {}

class DecrementCartQuantity extends CartEvent {}

// class UpdateProductPrice extends CartEvent {
//   final int totalPrice;
//
//   UpdateProductPrice({required this.totalPrice});
// }
