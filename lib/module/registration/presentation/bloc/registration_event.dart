part of 'registration_bloc.dart';

sealed class RegistrationEvent {
  const RegistrationEvent();
}

class CreateAccount extends RegistrationEvent {
  const CreateAccount({
    required this.name,
    required this.email,
    required this.gender,
    required this.phoneNumber,
    required this.dob,
    required this.languageCode,
    this.platform,
    this.inviteCode,
  });

  final String name;
  final String email;
  final String dob;
  final String gender;
  final int phoneNumber;
  final String countryCode = '+91';
  final String languageCode;
  final String? platform;
  final String? inviteCode;
}
