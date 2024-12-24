import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/i_delete_account_repository.dart';
import 'delete_account_event.dart';
import 'delete_account_state.dart';


class DeleteAccountBloc extends Bloc<DeleteAccountEvent, DeleteAccountState> {
  final IDeleteAccountRepository repository;

  DeleteAccountBloc(this.repository) : super(DeleteAccountInitialState()) {
    on<DeleteAccountRequest>(_onDeleteAccountRequest);
  }

  Future<void> _onDeleteAccountRequest(DeleteAccountRequest event, Emitter<DeleteAccountState> emit) async {
    emit(DeleteAccountLoadingState());
    try {
      final success = await repository.postDeleteAccount(event.deleteAccount);
      if (success) {
        emit(DeleteAccountSuccessState());
      } else {
        emit(DeleteAccountErrorState('Failed to delete account'));
      }
    } catch (e) {
      emit(DeleteAccountErrorState(e.toString()));
    }
  }
}
