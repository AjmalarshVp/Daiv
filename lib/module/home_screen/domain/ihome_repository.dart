import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';

import '../../store/cart/data/model/order_model.dart';
import '../../store/cart/data/model/payment_verify_model.dart';
import '../data/book_puja_model.dart';
import '../data/home_puja_details_model.dart';
import '../data/home_puja_list.dart';
import '../data/home_screen_reel.dart';

abstract interface class IHomeRepository {
  Future<List<HomeBanner>> getBanner();

  Future<CreateYourMandirModel> getYourTempleBanner();

  Future<List<HomeScreenPujaList>> getPujaList();

  Future<HomePujaDetailsModel> getPujaDetailsById(int id);

  Future<HomePujaBookModel> bookPuja(int id, String pujaType);

  Future<PaymentVerifyModel> verifyPayment(String orderId);
}
