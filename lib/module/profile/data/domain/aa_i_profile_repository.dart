
import '../model/ph_otp_model.dart';
import '../model/ph_otp_verify_model.dart';
import '../model/user_profile_get_model.dart';
import '../model/user_profile_post_model.dart';

abstract class IPhOtpSentRepository {
  Future<PhOtpSent> sendOtp({required String countryCode, required String phoneNumber});
}




abstract class IPhoneVerificationRepository {
  Future<void> verifyPhone(PhoneVerificationRequest request);
}



abstract class IUserProfileRepository {
  Future<UserProfileGetModel> fetchUserProfile();
}





abstract class IUserProfilePostRepository {
  Future<void> updateUserProfile(UserProfilePost profile);
}
