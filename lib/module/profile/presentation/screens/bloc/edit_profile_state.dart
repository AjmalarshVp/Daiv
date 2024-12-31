import '../../../data/model/ph_otp_model.dart';
import '../../../data/model/user_profile_get_model.dart';

abstract class PhOtpSentState {}

class PhOtpSentInitialState extends PhOtpSentState {}

class PhOtpSentLoadingState extends PhOtpSentState {}

class PhOtpSentSuccessState extends PhOtpSentState {
  final PhOtpSent otpSent;

  PhOtpSentSuccessState({required this.otpSent});
}

class PhOtpSentErrorState extends PhOtpSentState {
  final String message;

  PhOtpSentErrorState({required this.message});
}






abstract class PhoneVerificationState {}

class PhoneVerificationInitialState extends PhoneVerificationState {}

class PhoneVerificationLoadingState extends PhoneVerificationState {}

class PhoneVerificationSuccessState extends PhoneVerificationState {}

class PhoneVerificationErrorState extends PhoneVerificationState {
  final String message;

  PhoneVerificationErrorState(this.message);
}





abstract class UserProfileState {}

class UserProfileLoadingState extends UserProfileState {}

class UserProfileLoadedState extends UserProfileState {
  final UserProfileGetModel userProfile;

  UserProfileLoadedState({required this.userProfile});
}

class UserProfileErrorState extends UserProfileState {
  final String message;

  UserProfileErrorState({required this.message});
}


abstract class UserProfilePostState {}

class UserProfilePostInitial extends UserProfilePostState {}

class UserProfilePostLoading extends UserProfilePostState {}

class UserProfilePostSuccess extends UserProfilePostState {
  final String message;

  UserProfilePostSuccess(this.message);
}

class UserProfilePostError extends UserProfilePostState {
  final String error;

  UserProfilePostError(this.error);
}
