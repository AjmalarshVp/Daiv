import 'dart:convert';

import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/pujari/data/model/booking_model.dart';
import 'package:daiv/module/pujari/data/model/category_detail_model.dart';
import 'package:daiv/module/pujari/data/model/category_model.dart';
import 'package:daiv/module/pujari/data/model/filter_json_model.dart';
import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/data/model/get_pujari_cart.dart';
import 'package:daiv/module/pujari/data/model/option_model.dart';
import 'package:daiv/module/pujari/data/model/sub_category_model.dart';
import 'package:daiv/module/pujari/domain/pujari_repo.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart';
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import '../../../common_import.dart';
import '../data/model/booking_pooja.dart';

class PujariRepoImpl extends PujariRepo {
  final NetworkService service = NetworkService();

  @override
  Future<List<Response>> getAllPujariCategory() async {
    try {
      NetworkResponseModel responseModel = await service.get(
        endpoint: ApiEndPoints.getPujariCategory,
      );

      if (responseModel.error) {
        throw responseModel;
      }
      PujariCategoryModel model =
          PujariCategoryModel.fromJson(responseModel.body);
      return model.response;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<SubCategoryResponse>> getPujariSubCategory(int id) async {
    try {
      NetworkResponseModel responseModel = await service.get(
        endpoint: ApiEndPoints.getPujariSubCategory(id),
      );

      if (responseModel.error) {
        throw responseModel;
      }
      PujariSubCategoryModel model =
          PujariSubCategoryModel.fromJson(responseModel.body);
      return model.responses;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<CategoryDetailModel> getCategoryDetail(int id) async {
    try {
      NetworkResponseModel responseModel = await service.get(
        endpoint: ApiEndPoints.getCategoryDetail(id),
      );

      if (responseModel.error) {
        throw responseModel;
      }

      print("......subCategory........");
      CategoryDetailModel model =
          CategoryDetailModel.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw 'Error';
    }
  }

  @override
  Future<OptionsModel> getAllOption() async {
    try {
      NetworkResponseModel responseModel = await service.get(
        endpoint: ApiEndPoints.getAllOptions,
      );

      if (responseModel.error) {
        throw responseModel;
      }
      OptionsModel model = OptionsModel.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw 'Error';
    }
  }

  @override
  Future<List<PujariContent>> getFilteredPujari(FilterJsonModel data) async {

    print(".......calling..........");
    print(".......calling..........");
    print(".......calling..........");
    print(".......calling..........${data}");
    try {
      NetworkResponseModel responseModel = await service.get(
          endpoint: ApiEndPoints.getFilteredPujari,
          queryParameters: data.toJson());

      if (responseModel.error) {
        throw responseModel;
      }
      FilteredPujariModel model =
          FilteredPujariModel.fromJson(responseModel.body);
      return model.content ?? [];
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<GetPujariCart> addToPujariCart(BookingRequest request) async {
    try {
      NetworkResponseModel responseModel = await service.get(
          endpoint: ApiEndPoints.getPurohitCart, data: request.toJson());

      if (responseModel.error) {
        throw responseModel;
      }
      GetPujariCart model = GetPujariCart.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<GetPujariCart> bookingPooja(BookingPooja request) async {
    try {
      NetworkResponseModel responseModel = await service.post(
          endpoint: ApiEndPoints.bookingPooja, data: request.toJson());

      if (responseModel.error) {
        throw responseModel;
      }
      GetPujariCart model = GetPujariCart.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<bool> addToFav(int pujariId) async {
    try {
      NetworkResponseModel responseModel = await service.post(
          endpoint: ApiEndPoints.addToPujariFav,
          queryParameters: {"purohitId": pujariId});

      if (responseModel.error) {
        throw responseModel;
      }
      return true;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<bool> addToFavPuja(int pujariId) async {
    try {
      NetworkResponseModel responseModel = await service.post(
          endpoint: ApiEndPoints.addToPujaFav,
          queryParameters: {"pujaId": pujariId});

      if (responseModel.error) {
        throw responseModel;
      }
      print("resp[once........${responseModel.body}");
      return responseModel.body;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<PymnetOrderDetailsModel> initiatePayment(
      int cartId, int hundiAmound, bool isRedeemed) {
    // TODO: implement initiatePayment
    throw UnimplementedError();
  }

  @override
  Future<PaymentVerifyModel> verifyPayment(String orderId) async {
    try {
      NetworkResponseModel responseModel = await service.get(
          endpoint: ApiEndPoints.pujariPaymentVerification,
      queryParameters: {
            'cashFreeOrderId':orderId,
      },
      );

      if (responseModel.error) {
        throw responseModel;
      }
      PaymentVerifyModel model = PaymentVerifyModel.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw e.toString();
    }
  }
}
