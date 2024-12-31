import 'package:dio/dio.dart';

import '../../../../core/network/network_service.dart';
import '../../../../utils/constants/api_end_points.dart';

import '../model/ph_otp_model.dart';
import '../model/ph_otp_verify_model.dart';
import '../model/user_profile_get_model.dart';
import '../model/user_profile_post_model.dart';
import 'aa_i_profile_repository.dart';

class PhOtpSentRepository implements IPhOtpSentRepository {
  final _networkService = NetworkService();

  @override
  Future<PhOtpSent> sendOtp({required String countryCode, required String phoneNumber}) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postSendOtp,
        data: {
          'countryCode': countryCode,
          'phoneNumber': phoneNumber,
        },
      );

      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      // Assuming the response body contains the OTP response in JSON format
      return PhOtpSent.fromJson(response.body);
    } catch (e) {
      print('Error when making network call: $e');
      rethrow;
    }
  }
}







class PhoneVerificationRepository implements IPhoneVerificationRepository {
  final _networkService = NetworkService();


  @override
  Future<void> verifyPhone(PhoneVerificationRequest request) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postVerifyOtp, // The API endpoint for phone verification
        data: request.toJson(),
      );

      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      if (response.code != 200) {
        throw Exception('Failed to verify phone');
      }
    } catch (e) {
      print('Error when making network call: $e');
      rethrow;
    }
  }
}





class UserProfileGetRepositoryImpl implements IUserProfileRepository {
  final NetworkService _networkService;

  UserProfileGetRepositoryImpl(this._networkService);

  @override
  Future<UserProfileGetModel> fetchUserProfile() async {
    try {
      // Log API request details
      print('Fetching User Profile...');
      print('API Endpoint: ${ApiEndPoints.getUserProfile}');

      final response = await _networkService.get(
        endpoint: ApiEndPoints.getUserProfile,
      );

      // Log API response details
      print('API Response: ${response.body}');

      if (response.body is Map<String, dynamic>) {
        return UserProfileGetModel.fromJson(response.body);
      } else {
        throw Exception('Unexpected response format: ${response.body}');
      }
    } catch (e) {
      // Log error if any exception occurs
      print('Error fetching User Profile: $e');
      rethrow;
    }
  }
}








class UserProfilePostRepository implements IUserProfilePostRepository {
  final NetworkService _networkService;

  UserProfilePostRepository(this._networkService);

  @override
  Future<void> updateUserProfile(UserProfilePost profile) async {
    try {
      // Prepare the data (non-file fields) as queryParameters
      final queryParameters = {
        "fullName": profile.fullName,
        "email": profile.email,
        "countryCode": profile.countryCode,
        "phoneNumber": profile.phoneNumber,
        "bio": profile.bio,
        "address": profile.bio,  // You may want to verify if this should be profile.address
      };

      // Prepare the FormData for the profile picture
      FormData formData = FormData.fromMap({
        "profilePicture": await MultipartFile.fromFile(profile.profilePicture),
      });

      // Call the network service with queryParameters and formData
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postUpdateUserProfile,
        queryParameters: queryParameters,  // Send the non-file fields as query parameters
        formData: formData,  // Send the profile picture separately in FormData
      );

      if (response.code == 200 && response.body != null) {
        print("Profile updated successfully!");
      } else {
        print("Failed to update profile: ${response.message}");
      }
    } catch (e) {
      print("Error occurred while updating profile: $e");
      rethrow;
    }
  }
}
