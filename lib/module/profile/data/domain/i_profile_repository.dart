import '../model/ph_otp_model.dart';
import '../model/ph_otp_verify_model.dart';
import '../model/user_profile_get_model.dart';
import '../model/user_profile_post_model.dart';

abstract class IProfileRepository {
  Future<PhOtpSent> sendOtp(
      {required String countryCode, required String phoneNumber});

  Future<void> verifyPhone(PhoneVerificationRequest request);
  Future<bool> verifyEmail();

  Future<UserProfileGetModel> fetchUserProfile();

  Future<void> updateUserProfile(UserProfilePost profile);
}
