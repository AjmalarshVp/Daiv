part of 'cart_bloc.dart';

sealed class CartEvent {
  const CartEvent();
}

class AddToCart extends CartEvent {
  final int quantity;
  final int productId;

  AddToCart({
    required this.quantity,
    required this.productId,
  });
}

class GetCart extends CartEvent {}
