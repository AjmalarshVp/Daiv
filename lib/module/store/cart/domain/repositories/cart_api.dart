import 'package:daiv/module/store/cart/data/model/add_to_cart_model.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart'
    show PymnetOrderDetailsModel;
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';

import '../../../../seva/data/models/verify_payment_model.dart';

abstract class CartApi {
  Future<bool> addToCart(AddToCartModel data);

  Future<CartModel> getCart();

  Future<PymnetOrderDetailsModel> initiatePayment(int cartId,int addressId);
  Future<VerifyPaymentModel> verifyPayment(String orderId);
}
