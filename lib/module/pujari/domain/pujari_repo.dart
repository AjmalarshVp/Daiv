import 'package:daiv/module/pujari/data/model/booking_model.dart'
    show BookingRequest;
import 'package:daiv/module/pujari/data/model/booking_pooja.dart';
import 'package:daiv/module/pujari/data/model/category_detail_model.dart';
import 'package:daiv/module/pujari/data/model/category_model.dart';
import 'package:daiv/module/pujari/data/model/filter_json_model.dart';
import 'package:daiv/module/pujari/data/model/filtered_pujari_model.dart';
import 'package:daiv/module/pujari/data/model/get_pujari_cart.dart';
import 'package:daiv/module/pujari/data/model/option_model.dart';
import 'package:daiv/module/pujari/data/model/sub_category_model.dart';

import '../../store/cart/data/model/order_model.dart';
import '../../store/cart/data/model/payment_verify_model.dart';

abstract class PujariRepo {
  Future<List<Response>> getAllPujariCategory();

  Future<List<SubCategoryResponse>> getPujariSubCategory(int id);

  Future<CategoryDetailModel> getCategoryDetail(int id);

  Future<OptionsModel> getAllOption();

  Future<List<PujariContent>> getFilteredPujari(FilterJsonModel data);

  Future<GetPujariCart> addToPujariCart(BookingRequest request);

  Future<GetPujariCart> bookingPooja(BookingPooja request);
  Future<bool> addToFav(int  pujariId);
  Future<bool> addToFavPuja(int  pujariId);
  Future<PymnetOrderDetailsModel> initiatePayment(int cartId, int hundiAmound,bool isRedeemed);

  Future<PaymenttVerifyModel> verifyPayment(String orderId);
}
