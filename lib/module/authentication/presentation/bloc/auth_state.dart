part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthLogInState extends AuthState {
  AuthLogInState();
}

class AuthOtpState extends AuthState {
  final SignInResModel data;
  final int phoneNumber;
  final String countryCode;
  AuthOtpState(
      {required this.data,
      required this.phoneNumber,
      required this.countryCode});
}

class TryAgainState extends AuthState {
  final String errorMessage;
  TryAgainState({required this.errorMessage});
}

class GetOtpErrorState extends AuthState {
  final String errorMessage;
  GetOtpErrorState({required this.errorMessage});
}

class VerificationSuccessState extends AuthState {
  final bool isOldUser;
  final int phoneNumber;
  VerificationSuccessState(
      {required this.isOldUser, required this.phoneNumber});
}

class InvalidOtp extends AuthState {
  final SignInResModel data;
  final int phoneNumber;
  final String otp;
  final String countryCode;

  InvalidOtp(
      {required this.data,
      required this.phoneNumber,
      required this.otp,
      required this.countryCode});
}

class OtpSendingState extends AuthState {
  OtpSendingState();
}

// class OtpVerifyingState extends AuthState {
//   OtpVerifyingState();
// }

class GoToState extends AuthState {}
