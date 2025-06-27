import 'dart:math';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/store/cart/data/model/add_to_cart_model.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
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

// void _updatePrice(UpdateProductPrice event, Emitter<CartState> emit) async {
//   emit(UpdateProductPriceState(totalPrice: event.totalPrice));
// }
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
