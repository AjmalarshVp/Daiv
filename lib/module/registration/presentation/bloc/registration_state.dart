part of 'registration_bloc.dart';

sealed class RegistrationState extends Equatable {
  @override
  List<Object> get props => [];
}

class InitiateRegistration extends RegistrationState {
  InitiateRegistration();
}

class CreatingAccount extends RegistrationState {}

class AccountCreated extends RegistrationState {}

class Error extends RegistrationState {
  Error({required this.errorMessage});
  final String errorMessage;
}
