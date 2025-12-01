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

class PaymentSession extends CartState {
  final PymnetOrderDetailsModel data;

  PaymentSession({required this.data});
}

class PaymentErrorState extends CartState {
  final String data;

  PaymentErrorState({required this.data});
}

class PaymentVerificationState extends CartState {
  final VerifyPaymentModel data;

  PaymentVerificationState({required this.data});

  @override
  List<Object> get props => [Random().nextDouble()];
}
class PaymentLoadingState extends CartState {}