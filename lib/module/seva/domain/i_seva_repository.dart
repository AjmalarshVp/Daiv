import 'package:daiv/core/network/network_response_model.dart';
import 'package:daiv/module/seva/data/all_deity_model.dart';
import 'package:daiv/module/seva/data/available_temple_item_model.dart';
import 'package:daiv/module/seva/data/book_seva_model.dart';
import 'package:daiv/module/seva/data/explore_temple_data_with_all_item_model.dart';
import 'package:daiv/module/seva/data/explore_temple_model.dart';
import 'package:daiv/module/seva/data/seva_model.dart' as seva;
import 'package:daiv/module/seva/data/temple_data_by_diety_model.dart';
import 'package:daiv/module/seva/data/temple_with_donations_model.dart';
import 'package:daiv/module/seva/data/temple_with_prasadhams_model.dart';
import 'package:daiv/module/seva/data/temple_with_sevas_model.dart';
import 'package:daiv/module/seva/data/time_slot_model.dart';
import 'package:daiv/module/seva/data/verify_payment_model.dart';
import 'package:daiv/module/seva/presentation/widgets/new_details_widget.dart';

import '../../store/cart/data/model/order_model.dart';
import '../../store/cart/data/model/payment_verify_model.dart';
import '../data/get_deiti_id.dart';
import '../data/get_temple_by_id.dart';
import '../data/my_donations_model.dart';
import '../data/seva_cart.dart';
import '../data/single_temple_community_info_model.dart';

abstract interface class ISevaRepository {
  Future<GetTempleById> getItemsByType({required String itemType});

  Future<AvailableTypeTempleModel> getTemplesByItemId({
    required String itemId,
    required String itemType,
  });

  Future<TempleWithSevasModel> getTempleSevasByTempleId({
    required String templeId,
    required String item,
  });

  Future<TempleWithPrasadhamsModel> getTemplePrasadhamsByTempleId({
    required String templeId,
    required String item,
  });

  Future<TempleWithDonationsModel> getTempleDonationsByTempleId({
    required String templeId,
    required String item,
  });

  Future<NetworkResponseModel> orderSeva({
    required String sevaId,
    required List<CheckOutAddressModel> participants,
    required String name,
    required String addressLine1,
    required String country,
    required String sevaDate,
    required String countryCode,
    required String phoneNumber,
  });

  Future<NetworkResponseModel> orderPrasadham({
    required String templeId,
    required String itemName,
    required String quantity,
    required String price,
    required String name,
    required String phoneNumber,
    required String addressLine1,
  });

  Future<NetworkResponseModel> orderDonation({
    required String fullName,
    required String phoneNumber,
    required String email,
    required double amount,
    required String campaignId,
  });

  Future<TempleExploreModel> getExploreTemples(
      int? id, String? type, String? deity);

  Future<ExploreTempleDataWithAllItems> getAllItemsByTempleId(String templeId);

  Future<SingleTempleCommunityInfoModel> getSingleTempleCommunityInfo(
      String templeId);

  Future<AllDeityModel> getAllDeities();

  Future<TempleDataByDeityModel> getAllTemplesByDeity(String deityName);

  Future<bool> addTempleToFav(String templeId);

  Future<TimeSlotModel> fetchTimeSlot(int templeId);

  Future<bool> bookSeva(SevaBookingRequest requestBody);

  Future<bool> bookDonation(int id, double amount);

  Future<bool> removeSevaBooking(int id, int itemId);

  Future<SevaCart> getSevaCart(int templeId);

  Future<GetDietyByid> getDeityById();

  Future<PymnetOrderDetailsModel> initiatePayment(
      int cartId, int hundiAmound, bool isRedeemed);

  Future<VerifyPaymentModel> verifyPayment(String orderId);

  Future<MyDonationModel> getAllUserDonation();
}
