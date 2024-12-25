part of 'cart_bloc.dart';

sealed class CartEvent {
  const CartEvent();
}

class AddToCart extends CartEvent {
  final int quantity;
  final int productId;
  final int variantId;

  AddToCart({
    required this.quantity,
    required this.productId,
    required this.variantId,
  });
}

class GetCart extends CartEvent {}
