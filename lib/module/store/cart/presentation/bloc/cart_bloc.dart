import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/seva/data/verify_payment_model.dart';
import 'package:daiv/module/store/cart/data/model/add_to_cart_model.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart';
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api_impl.dart'
    show CartApiImpl;
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_event.dart';

part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartApi cartApi;

  CartBloc({required this.cartApi}) : super(InitialState()) {
    on<AddToCart>(_addedToCart);
    on<GetCart>(_getCart);
    on<InitiatePayment>(_initiatePayment);
    on<VerifyPaymentEvent>(_verifyPaymentEvent);

    // on<UpdateProductPrice>(_updatePrice);
  }

  void _addedToCart(AddToCart event, Emitter<CartState> emit) async {
    try {
      await cartApi.addToCart(AddToCartModel(
        quantity: event.quantity,
        productId: event.productId,
        productType: event.productType,
      ));
      CartModel response = await cartApi.getCart();
      emit(Cart(data: response));
    } on NetworkResponseModel catch (e) {
      emit(CartError(errorMessage: e.message));
    }
  }

  void _getCart(GetCart event, Emitter<CartState> emit) async {
    try {
      CartModel response = await cartApi.getCart();
      emit(Cart(data: response));
    } on NetworkResponseModel catch (e) {
      emit(CartError(errorMessage: e.message));
    }
  }

  _initiatePayment(InitiatePayment event, Emitter<CartState> emit) async {
    print(".........payment${event.cartId},${event.addressId}");

    emit(PaymentLoadingState());
    try {
      PymnetOrderDetailsModel res =
          await cartApi.initiatePayment(event.cartId, event.addressId);
      emit(PaymentSession(data: res));
    } catch (e) {
      emit(PaymentErrorState(data: e.toString()));
    }
  }

  _verifyPaymentEvent(VerifyPaymentEvent event, Emitter<CartState> emit) async {
    try {
      VerifyPaymentModel res = await cartApi.verifyPayment(event.id);
      emit(PaymentVerificationState(data: res));
    } catch (e) {
      emit(PaymentErrorState(data: e.toString()));
    }
  }
}

// class CartBlocSingleton {
//   CartBloc value = CartBloc(cartApi: CartApiImpl());
//
//   static final CartBlocSingleton _instance = CartBlocSingleton._internal();
//
//   static CartBlocSingleton get instance => _instance;
//
//   CartBlocSingleton._internal();
// }
