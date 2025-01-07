import 'package:equatable/equatable.dart';

import '../../../data/model/ph_otp_model.dart';
import '../../../data/model/user_profile_get_model.dart';

abstract class ProfileState extends Equatable {
  @override
  List<Object> get props => [];
}

class PhOtpSentInitialState extends ProfileState {}

class PhOtpSentLoadingState extends ProfileState {}

class PhOtpSentSuccessState extends ProfileState {
  final PhOtpSent otpSent;

  PhOtpSentSuccessState({required this.otpSent});
}

class PhOtpSentErrorState extends ProfileState {
  final String message;

  PhOtpSentErrorState({required this.message});
}

class PhoneVerificationInitialState extends ProfileState {}

class PhoneVerificationLoadingState extends ProfileState {}

class PhoneVerificationSuccessState extends ProfileState {}

class PhoneVerificationErrorState extends ProfileState {
  final String message;

  PhoneVerificationErrorState(this.message);
}

class UserProfileLoadingState extends ProfileState {}

class UserProfileLoadedState extends ProfileState {
  final UserProfileGetModel userProfile;

  UserProfileLoadedState({required this.userProfile});
}

class UserProfileErrorState extends ProfileState {
  final String message;

  UserProfileErrorState({required this.message});
}

class UserProfilePostInitial extends ProfileState {}

class UserProfilePostLoading extends ProfileState {}

class UserProfilePostSuccess extends ProfileState {
  final String message;

  UserProfilePostSuccess(this.message);
}

class UserProfilePostError extends ProfileState {
  final String error;

  UserProfilePostError(this.error);
}

class VerificationMailSent extends ProfileState {
  final bool error;

  VerificationMailSent(this.error);
  @override
  List<Object> get props => [error];
}
