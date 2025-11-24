import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/core/network/network_service.dart';
import 'package:daiv/module/language/domain/use_case.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/book_seva_model.dart';
import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/get_deiti_id.dart';
import 'package:daiv/module/seva/data/seva_cart.dart';
import 'package:daiv/module/seva/data/temple_data_by_diety_model.dart';
import 'package:daiv/module/seva/data/temple_with_donations_model.dart';
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/data/time_slot_model.dart';
import 'package:daiv/module/seva/domain/i_seva_repository.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';
import 'package:daiv/module/store/cart/data/model/order_model.dart'
    show PymnetOrderDetailsModel;
import 'package:daiv/module/store/cart/data/model/payment_verify_model.dart';
import 'package:daiv/utils/constants/api_end_points.dart';

import '../data/get_temple_by_id.dart';
import '../data/my_donations_model.dart';
import '../data/single_temple_community_info_model.dart';
import '../data/verify_payment_model.dart';

final class SevaRepositoryImpl implements ISevaRepository {
  final _networkService = NetworkService();

  @override
  Future<GetTempleById> getItemsByType({required String itemType}) async {
    late String endpoint;
    switch (itemType) {
      case "SEVA":
        endpoint = ApiEndPoints.getSevaByItem;
        break;

      case "DONATION":
        endpoint = ApiEndPoints.getDonationByItem;
        break;

      case "STATE":
        endpoint = ApiEndPoints.getStateByItem;
        break;

      default:
        throw ArgumentError('❌ Unknown itemId: $itemType');
    }

    final res = await _networkService.get(
      endpoint: endpoint,
    );

    // final res = await _networkService.get(
    //   endpoint: ApiEndPoints.getSevaByItem,
    //   queryParameters: {
    //     'itemType': itemType,
    //   },
    // );

    return GetTempleById.fromJson(res.body);
  }

  @override
  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getTemplesByItem,
      queryParameters: {
        'itemType': itemType,
        'itemId': itemId,
      },
    );
    return AvailableTypeTempleModel.fromJson(res.body);
  }

  @override
  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    return TempleWithSevasModel.fromJson(res.body);
  }

  @override
  Future<TempleWithPrasadhamsModel> getTemplePrasadhamsByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );
    return TempleWithPrasadhamsModel.fromJson(res.body);
  }

  @override
  Future<NetworkResponseModel> orderSeva({
    required String sevaId,
    required List<CheckOutAddressModel> participants,
    required String name,
    required String addressLine1,
    required String country,
    required String sevaDate,
    required String countryCode,
    required String phoneNumber,
  }) async {
    final res = await _networkService.post(
      endpoint: ApiEndPoints.orderSeva,
      data: {
        'sevaId': sevaId,
        'participants': participants.map((e) => e.toJson()).toList(),
        'address': {
          'name': name,
          'phoneNumber': phoneNumber,
          'addressLine1': addressLine1,
          // 'city': null,
          // 'state': null,
          'country': country,
          // 'pinCode': null,
        },
        'sevaDate': sevaDate,
        'countryCode': countryCode,
        'phoneNumber': phoneNumber,
      },
    );
    return res;
  }

  @override
  Future<NetworkResponseModel> orderPrasadham({
    required String templeId,
    required String itemName,
    required String quantity,
    required String price,
    required String name,
    required String phoneNumber,
    required String addressLine1,
  }) async {
    final res = await _networkService.post(
      endpoint: ApiEndPoints.orderPrasadham,
      data: {
        'templeId': templeId,
        'items': [
          {
            "name": itemName,
            "quantity": quantity,
            "price": price,
          }
        ],
        'address': {
          'name': name,
          'phoneNumber': phoneNumber,
          'addressLine1': addressLine1,
          // 'city': null,
          // 'state': null,
          'country': 'IN',
          // 'pinCode': null,
        },
      },
    );
    return res;
  }

  @override
  Future<TempleWithDonationsModel> getTempleDonationsByTempleId({
    required String templeId,
    required String item,
  }) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
        'itemType': item,
      },
    );

    return TempleWithDonationsModel.fromJson(res.body);
  }

  @override
  Future<NetworkResponseModel> orderDonation({
    required String fullName,
    required String phoneNumber,
    required String email,
    required double amount,
    required String campaignId,
  }) async {
    final res = await _networkService.post(
      endpoint: '${ApiEndPoints.orderDonation}$campaignId',
      queryParameters: {
        'amount': amount.toInt(),
      },
      data: {
        'phoneNumber': phoneNumber,
        'fullName': fullName,
        'email': email,
      },
    );
    return res;
  }

  @override
  Future<TempleExploreModel> getExploreTemples(
      int? id, String? type, String? deity) async {
    print("............deity...${deity}");
    final res = await _networkService
        .get(endpoint: ApiEndPoints.getExploreTemple, queryParameters: {
      'page': 0,
      'size': 1000,
      if (deity != null) "mainDeityName": deity,
      if (id != null && type != null) type: id,
      'languageCode': await LanguageUseCase().checkIfThereAnyLocale(),
    });
    return TempleExploreModel.fromJson(res.body);
  }

  @override
  Future<ExploreTempleDataWithAllItems> getAllItemsByTempleId(
    String templeId,
  ) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getSevaByTemple,
      queryParameters: {
        'templeId': templeId,
      },
    );
    return ExploreTempleDataWithAllItems.fromJson(res.body);
  }

  @override
  Future<SingleTempleCommunityInfoModel> getSingleTempleCommunityInfo(
      String templeId) async {
    final res = await _networkService.get(
      endpoint: "${ApiEndPoints.getSingleTempleCommunityInfo}/$templeId",
    );

    final data = res.body;

    return SingleTempleCommunityInfoModel.fromJson(data);
  }

  @override
  Future<AllDeityModel> getAllDeities() async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getAllMainDeities,
    );
    return AllDeityModel.fromJson(res.body);
  }

  @override
  Future<TempleDataByDeityModel> getAllTemplesByDeity(String deityName) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getExploreTemple,
      queryParameters: {
        'mainDeityName': deityName,
      },
    );
    return TempleDataByDeityModel.fromJson(res.body);
  }

  @override
  Future<bool> addTempleToFav(String templeId) async {
    final res = await _networkService.post(
      endpoint: ApiEndPoints.addTempleFav,
      queryParameters: {
        'templeId': templeId,
      },
    );
    return res.code == 200 || res.code == 201;
  }

  @override
  Future<TimeSlotModel> fetchTimeSlot(int templeId) async {
    final res = await _networkService.get(
      endpoint: "${ApiEndPoints.fetchTimeSLot}/$templeId",
    );
    return TimeSlotModel.fromJson(res.body);
  }

  @override
  Future<bool> bookSeva(SevaBookingRequest requestBody) async {
    final res = await _networkService.post(
        endpoint: ApiEndPoints.bookSeva, data: requestBody.toJson());

    return true;
  }

  @override
  Future<bool> bookDonation(int id, double amount) async {
    final res = await _networkService.post(
        endpoint: ApiEndPoints.bookDonation(id),
        queryParameters: {"amount": amount.toInt()});

    return true;
  }

  @override
  Future<bool> removeSevaBooking(int id, int itemId) async {
    final res = await _networkService.delete(
        endpoint: ApiEndPoints.removeSeva(itemId),
        data: {"itemType": "SEVA", "itemId": id});
    return true;
  }

  @override
  Future<SevaCart> getSevaCart(int templeId) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getSevaCart,
        queryParameters: {"templeId": templeId});

    return SevaCart.fromJson(res.body);
  }

  @override
  Future<GetDietyByid> getDeityById() async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.detDeityById,
    );
    return GetDietyByid.fromJson(res.body);
  }

  @override
  Future<VerifyPaymentModel> verifyPayment(String orderId) async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.verifySevaPayment,
      queryParameters: {
        'cashFreeOrderId': orderId,
      },
    );
    if (res.error) {
      throw res;
    }
    final data = VerifyPaymentModel.fromJson(res.body);
    return data;
  }

  @override
  Future<PymnetOrderDetailsModel> initiatePayment(
      int cartId, int hundiAmound, bool isRedeemed) async {
    NetworkResponseModel response = await _networkService
        .post(endpoint: ApiEndPoints.sevaCheckout(cartId), queryParameters: {
      // "cartId": cartId,
      "isMudraRedeemed": isRedeemed,
      "hundiContribution": hundiAmound
    });
    if (response.error) {
      throw response;
    }
    return PymnetOrderDetailsModel.fromJson(response.body);
  }

   @override
  Future<MyDonationModel> getAllUserDonation()async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getAllUserDonations,
    );
    if (res.error) {
      throw res;
    }
    return MyDonationModel.fromJson(res.body);
  }
}
