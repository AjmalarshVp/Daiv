import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/store/cart/data/model/add_to_cart_model.dart';
import 'package:daiv/module/store/cart/data/model/cart_model.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart';
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';
import 'package:daiv/module/store/cart/domain/repositories/cart_api.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import '../../../../seva/data/models/verify_payment_model.dart';

class CartApiImpl extends CartApi {
  final NetworkService networkService = NetworkService();

  @override
  Future<bool> addToCart(AddToCartModel data) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.addToCart, data: data.toJson());
    if (response.error) {
      throw response;
    }
    return Future.value(true);
  }

  @override
  Future<CartModel> getCart() async {
    NetworkResponseModel response =
        await networkService.get(endpoint: ApiEndPoints.getCart);
    if (response.error) {
      throw response;
    }
    return CartModel.fromJson(response.body);
  }

  @override
  Future<PymnetOrderDetailsModel> initiatePayment(
      int cartId, int addressId) async {
    NetworkResponseModel response = await networkService.post(
        endpoint: ApiEndPoints.getOrderDetails,
        queryParameters: {"cartId": cartId, "addressId": addressId});
    if (response.error) {
      throw response.message;
    }
    return PymnetOrderDetailsModel.fromJson(response.body);
  }

  @override
  Future<VerifyPaymentModel> verifyPayment(String orderId) async {
    NetworkResponseModel response = await networkService.get(
        endpoint: ApiEndPoints.verifyMerchandisePayment,
        queryParameters: {"cashFreeOrderId": orderId});
    if (response.error) {
      throw response.message;
    }
    return VerifyPaymentModel.fromJson(response.body);
  }
}
