part of 'auth_bloc.dart';

sealed class AuthEvent {
  const AuthEvent();
}

class InitiateAuthEvent extends AuthEvent {
  InitiateAuthEvent();
}

class GetOtpEvent extends AuthEvent {
  final int phoneNumber;
  final String countryCode;
  GetOtpEvent({this.countryCode = '+91', required this.phoneNumber});
}

class VerifyOtpEvent extends AuthEvent {
  final int phoneNumber;
  final String otp;
  final String countryCode = '+91';
  final bool isOldUser;
  final String languageSelected;
  VerifyOtpEvent(
      {required this.phoneNumber,
      required this.otp,
      required this.isOldUser,
      required this.languageSelected});
}

class TryLetterEvent extends AuthEvent {
  TryLetterEvent();
}

class GoToEvent extends AuthEvent {}
