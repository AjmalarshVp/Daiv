import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/home_screen/data/CreateYourMandirModel.dart';
import 'package:daiv/module/home_screen/data/banner_model.dart';
import 'package:daiv/module/home_screen/data/book_puja_model.dart';
import 'package:daiv/module/home_screen/data/home_puja_details_model.dart';
import 'package:daiv/module/home_screen/data/home_puja_list.dart';
import 'package:daiv/module/home_screen/data/home_screen_reel.dart';
import 'package:daiv/module/home_screen/domain/ihome_repository.dart';
import 'package:daiv/module/home_screen/presentation/screen/add_daiv_details_screen.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart';
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

final class HomeRepository implements IHomeRepository {
  final _networkService = NetworkService();

  @override
  Future<List<HomeBanner>> getBanner() async {
    String lang = await LanguageUseCase().checkIfThereAnyLocale();

    final res = await _networkService.get(
        endpoint: ApiEndPoints.homeBanner,
        queryParameters: {'languageCode': lang, "screenName": "HOME"});
    if (res.error) {
      throw res;
    }

    HomeBannerModel quizModel = HomeBannerModel.fromJson(
      res.body,
    );
    return quizModel.banners ?? [];
  }

  Future<CreateYourMandirModel> getYourTempleBanner() async {
    // String lang = await LanguageUseCase().checkIfThereAnyLocale();
    final res = await _networkService.get(
        endpoint: ApiEndPoints.createYourMandirBanner);
    if (res.error) {
      throw res;
    }
    return CreateYourMandirModel.fromJson(res.body);
  }

  @override
  Future<List<HomeScreenPujaList>> getPujaList() async {
    final res =
        await _networkService.get(endpoint: ApiEndPoints.howeScreenPujaList);
    if (res.error) {
      throw res;
    }
    final data = HomeScreenPuja.fromJson(res.body);
    return data.content ?? [];
  }

  @override
  Future<HomePujaDetailsModel> getPujaDetailsById(int id) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.howeScreenPujaDetails(id));
    if (res.error) {
      throw res;
    }
    HomePujaDetailsModel data = HomePujaDetailsModel.fromJson(res.body);
    return data;
  }

  @override
  Future<PaymentVerifyModel> verifyPayment(String orderId) async {
    try {
      final responseModel = await _networkService.get(
        endpoint: ApiEndPoints.pujariPaymentVerification,
        queryParameters: {
          'cashFreeOrderId': orderId,
        },
      );

      if (responseModel.error) {
        throw responseModel;
      }
      PaymentVerifyModel model =
          PaymentVerifyModel.fromJson(responseModel.body);
      return model;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<HomePujaBookModel> bookPuja(int id, String pujaType,
      List<DaivCheckoutModel> addresses, int addressId) async {
    final res = await _networkService
        .post(endpoint: ApiEndPoints.bookHomePuja(id), data: {
      "pujaType": pujaType,
      "pujaParticipants": addresses.map((e) => e.toJson()).toList(),
      "addressId": addressId,
      // "phoneNumber": "8122857384"
    });
    if (res.error) {
      throw res;
    }
    HomePujaBookModel data = HomePujaBookModel.fromJson(res.body);
    return data;
  }
}
