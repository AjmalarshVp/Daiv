import 'package:daiv/module/store/cart/data/model/add_to_cart_model.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';

abstract class CartApi {
  Future<bool> addToCart(AddToCartModel data);
  Future<CartModel> getCart();
}
