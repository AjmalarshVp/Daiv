abstract class DeleteAccountState {}

class DeleteAccountInitialState extends DeleteAccountState {}

class DeleteAccountLoadingState extends DeleteAccountState {}

class DeleteAccountSuccessState extends DeleteAccountState {}

class DeleteAccountErrorState extends DeleteAccountState {
  final String message;

  DeleteAccountErrorState(this.message);
}
