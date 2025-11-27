import 'package:daiv/module/profile/data/model/followers_following_model.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/data/model/mudras_history_model.dart';
import 'package:daiv/module/profile/data/model/order_list.dart';
import 'package:daiv/module/profile/data/model/other_user_profile_model.dart';
import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/module/profile/data/model/puja_order_detail.dart';
import 'package:daiv/module/profile/data/model/pujari_booked_model.dart';
import 'package:daiv/module/profile/data/model/total_coins_model.dart';

import '../model/follower_model.dart';
import '../model/following_model.dart';
import '../model/ph_otp_model.dart';
import '../model/ph_otp_verify_model.dart';
import '../model/seva_details_model.dart';
import '../model/user_profile_get_model.dart';
import '../model/user_profile_post_model.dart';

abstract class IProfileRepository {
  Future<PhOtpSent> sendOtp(
      {required String countryCode, required String phoneNumber});

  Future<void> verifyPhone(PhoneVerificationRequest request);

  Future<bool> verifyEmail();

  Future<UserProfileModel> fetchUserProfile();

  Future<void> updateUserProfile(UserProfilePost profile);

  Future<TotalCoinsModel> getTotalCoins();

  Future<FollowersFollowingModel> getAllFollowersAndFollowing();

  Future<GeneralUserModel> getAllGeneralUsers();

  Future<MudrasHistoryModel> getAllMudrasHistory();

  Future<List<FollowerDataModel>> getAllFollowers();

  Future<List<FollowingDataModel>> getAllFollowing();

  Future<bool> toggleFollow(int userId);

  Future<OtherUserProfileModel> getOtherUserProfile(int userId);

  Future<List<OrderDatum>> fetchOrderList();

  Future<OrderDetails> fetchSevaOrderDetails(int id);

  Future<PujaOrderDetails> fetchPujaOrderDetails(int id);

  Future<ProductOrderDetails> fetchProductOrderDetails(int id);

  Future<PujariBookedModel> fetchBookedPujariDetails(int id);

  Future<bool> cancelPuja(int id);
  Future<void> emailVerified(String value);
  Future<bool> rateAProduct(FeedbackProductQuery item);
}
