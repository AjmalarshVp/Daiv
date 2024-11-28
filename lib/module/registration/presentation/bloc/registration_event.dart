part of 'registration_bloc.dart';

sealed class RegistrationEvent {
  const RegistrationEvent();
}

class GetNameEvent extends RegistrationEvent {
  GetNameEvent();
}

class GetGenderEvent extends RegistrationEvent {
  final String name;
  final String email;
  GetGenderEvent({required this.name, required this.email});
}

class GetBODEvent extends RegistrationEvent {
  final String gender;
  GetBODEvent({required this.gender});
}

class CreateAccount extends RegistrationEvent {
  const CreateAccount({
    required this.phoneNumber,
    required this.dob,
    this.platform,
    this.inviteCode,
  });

  final String dob;
  final int phoneNumber;
  final String countryCode = '+91';
  final String? platform;
  final String? inviteCode;
}
