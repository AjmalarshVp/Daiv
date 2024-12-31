import '../../../data/model/ph_otp_verify_model.dart';
import '../../../data/model/user_profile_post_model.dart';

abstract class PhOtpSentEvent {}

class SendOtp extends PhOtpSentEvent {
  final String countryCode;
  final String phoneNumber;

  SendOtp({required this.countryCode, required this.phoneNumber});
}



abstract class PhoneVerificationEvent {}

class VerifyPhone extends PhoneVerificationEvent {
  final PhoneVerificationRequest request;

  VerifyPhone(this.request);
}


abstract class UserProfileEvent {}

class FetchUserProfileEvent extends UserProfileEvent {}



abstract class UserProfilePostEvent {}

class UpdateUserProfileEvent extends UserProfilePostEvent {
  final UserProfilePost profile;

  UpdateUserProfileEvent(this.profile);
}
