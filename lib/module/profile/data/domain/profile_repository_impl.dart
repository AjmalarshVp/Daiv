import 'package:daiv/module/profile/data/model/follower_model.dart';
import 'package:daiv/module/profile/data/model/followers_following_model.dart';
import 'package:daiv/module/profile/data/model/following_model.dart';
import 'package:daiv/module/profile/data/model/general_users_model.dart';
import 'package:daiv/module/profile/data/model/mudras_history_model.dart';
import 'package:daiv/module/profile/data/model/other_user_profile_model.dart';
import 'package:daiv/module/profile/data/model/product_order_details.dart';
import 'package:daiv/module/profile/data/model/puja_order_detail.dart';
import 'package:daiv/module/profile/data/model/pujari_booked_model.dart';
import 'package:daiv/module/profile/data/model/total_coins_model.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/api_end_points.dart';
import '../model/order_list.dart';
import '../model/ph_otp_model.dart';
import '../model/ph_otp_verify_model.dart';
import '../model/seva_details_model.dart';
import '../model/user_profile_get_model.dart';
import '../model/user_profile_post_model.dart';
import 'i_profile_repository.dart';

class ProfileRepository implements IProfileRepository {
  final _networkService = NetworkService();

  @override
  Future<PhOtpSent> sendOtp(
      {required String countryCode, required String phoneNumber}) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postSendOtp,
        data: {
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
        },
      );

      if (response.code == 200) {
        return PhOtpSent.fromJson(response.body);
      } else {
        throw Exception('Failed to send OTP: ${response.message}');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> verifyPhone(PhoneVerificationRequest request) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postVerifyOtp,
        data: request.toJson(),
      );

      if (response.code != 200) {
        throw Exception('Failed to verify phone');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserProfileModel> fetchUserProfile() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getUserProfile,
      );

      if (response.body is Map<String, dynamic>) {
        return UserProfileModel.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String> updateUserProfile(UserProfilePost profile) async {
    try {
      final queryParameters = {
        "fullName": profile.fullName,
        "email": profile.email,
        "countryCode": profile.countryCode,
        "phoneNumber": profile.phoneNumber,
        "bio": profile.bio,
        "address": profile.address,
      };

      final formData = FormData.fromMap({
        if (profile.profilePicture.isNotEmpty)
          "profilePicture":
              await MultipartFile.fromFile(profile.profilePicture),
      });

      final response = await _networkService.post(
        endpoint: ApiEndPoints.postUpdateUserProfile,
        queryParameters: queryParameters,
        formData: formData,
      );

      if (response.code == 200 && response.body != null) {
        return "Profile updated successfully!";
      } else {
        return "Failed to update profile: ${response.message}";
      }
    } catch (e) {
      return "Error occurred while updating profile: $e";
    }
  }

  @override
  Future<bool> verifyEmail() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.postVerifyEmail,
      );

      if (response.error) {
        throw response;
      } else {
        return true;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> emailVerified(String value) async {
    print("......Value....$value");
    print("..........$value");
    print("..........$value");
    try {
      final response = await _networkService
          .put(endpoint: ApiEndPoints.verifyEmail, data: {"verifyCode": value});

      if (response.error) {
        throw response;
      } else {
        return true;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  Future<TotalCoinsModel> getTotalCoins() async {
    final res = await _networkService.get(
      endpoint: ApiEndPoints.getTotalCoins,
    );
    return TotalCoinsModel.fromJson(res.body);
  }

  @override
  Future<FollowersFollowingModel> getAllFollowersAndFollowing() async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getFollowersAndFollowing,
        queryParameters: {"size": 1000, "page": 0});
    return FollowersFollowingModel.fromJson(res.body);
  }

  @override
  Future<GeneralUserModel> getAllGeneralUsers() async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getGeneralUsers,
        queryParameters: {"size": 1000, "page": 0});

    return GeneralUserModel.fromJson(res.body);
  }

  @override
  Future<MudrasHistoryModel> getAllMudrasHistory() async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getMudrasHistory,
        queryParameters: {"size": 1000, "page": 0});
    return MudrasHistoryModel.fromJson(res.body);
  }

  @override
  Future<bool> toggleFollow(int userId) async {
    final res = await _networkService
        .put(endpoint: ApiEndPoints.toggleFollow, queryParameters: {
      "followingId": userId,
    });
    return res.body ?? false;
  }

  @override
  Future<List<FollowerDataModel>> getAllFollowers() async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getFollowers,
        queryParameters: {"size": 10000, "page": 0});
    FollowerDetails followerDetails = FollowerDetails.fromJson(res.body);
    List<FollowerDataModel>? followingList = followerDetails.content;

    return followingList ?? [];
  }

  @override
  Future<List<FollowingDataModel>> getAllFollowing() async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getFollowing,
        queryParameters: {"size": 10000, "page": 0});
    FollowingDetails followerDetails = FollowingDetails.fromJson(res.body);

    List<FollowingDataModel>? followingList = followerDetails.content;
    return followingList ?? [];
  }

  @override
  Future<OtherUserProfileModel> getOtherUserProfile(int userId) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.getOtherUsers
            .replaceFirst('{targetId}', userId.toString()));
    return OtherUserProfileModel.fromJson(res.body);
  }

  @override
  Future<List<OrderDatum>> fetchOrderList() async {
    final res =
        await _networkService.get(endpoint: ApiEndPoints.fetchOrderList);
    if (res.error) {
      throw res;
    }
    final data = OrderList.fromJson(res.body);
    return data.orderData ?? [];
  }

  @override
  Future<OrderDetails> fetchSevaOrderDetails(int id) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.fetchSevaOrderDetails(id));
    if (res.error) {
      throw res;
    }
    final data = OrderDetails.fromJson(res.body);
    return data;
  }

  @override
  Future<PujaOrderDetails> fetchPujaOrderDetails(int id) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.fetchPujaOrderDetails(id));
    if (res.error) {
      throw res;
    }
    final data = PujaOrderDetails.fromJson(res.body);

    return data;
  }

  @override
  Future<ProductOrderDetails> fetchProductOrderDetails(int id) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.fetchProductOrderDetails(id));
    if (res.error) {
      throw res;
    }
    final data = ProductOrderDetails.fromJson(res.body);

    return data;
  }

  @override
  Future<bool> rateAProduct( FeedbackProductQuery item) async {
    final res = await _networkService.post(
        endpoint: ApiEndPoints.rateAProduct,
        data: {"productId":item.productId,"productType":item.productType,"rating":item.raiting,"comments":item.comments}
    );
    if (res.error) {
      throw res;
    }
    if (res.code == 201) {
      return true;
    }else{
      return false;
    }
  }



  @override
  Future<PujariBookedModel> fetchBookedPujariDetails(int id) async {
    final res = await _networkService.get(
        endpoint: ApiEndPoints.fetchBookedPujariDetails(id));
    if (res.error) {
      throw res;
    }
    final data = PujariBookedModel.fromJson(res.body);

    return data;
  }

  @override
  Future<bool> cancelPuja(int id) async {
    final res =
        await _networkService.post(endpoint: ApiEndPoints.cancelPuja(id));
    if (res.error) {
      throw res;
    }

    return res.body;
  }
}
