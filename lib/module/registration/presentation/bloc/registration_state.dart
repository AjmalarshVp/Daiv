part of 'registration_bloc.dart';

sealed class RegistrationState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitiateRegistration extends RegistrationState {
  InitiateRegistration();
}

class GenderState extends RegistrationState {
  GenderState();
}

class SelectDOBState extends RegistrationState {
  SelectDOBState();
}

class CreatingAccount extends RegistrationState {}

class AccountCreated extends RegistrationState {}

class Error extends RegistrationState {
  Error({required this.errorMessage});
  final String errorMessage;
}
