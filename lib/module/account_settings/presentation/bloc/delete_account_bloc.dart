// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../domain/i_delete_account_repository.dart';
// import 'delete_account_event.dart';
// import 'delete_account_state.dart';
//
//
// class DeleteAccountBloc extends Bloc<DeleteAccountEvent, DeleteAccountState> {
//   final IDeleteAccountRepository repository;
//
//   DeleteAccountBloc(this.repository) : super(DeleteAccountInitialState()) {
//     on<DeleteAccountRequest>(_onDeleteAccountRequest);
//   }
//
//   Future<void> _onDeleteAccountRequest(DeleteAccountRequest event, Emitter<DeleteAccountState> emit) async {
//     emit(DeleteAccountLoadingState());
//     try {
//       final success = await repository.postDeleteAccount(event.deleteAccount);
//       if (success) {
//         emit(DeleteAccountSuccessState());
//       } else {
//         emit(DeleteAccountErrorState('Failed to delete account'));
//       }
//     } catch (e) {
//       emit(DeleteAccountErrorState(e.toString()));
//     }
//   }
// }
//
//
//
// class DeleteReasonBloc extends Bloc<DeleteReasonEvent, DeleteReasonState> {
//   final IDeleteReasonRepository repository;
//
//   DeleteReasonBloc(this.repository) : super(DeleteReasonLoadingState()) {
//     on<FetchDeleteReasons>(_onFetchDeleteReasons);
//     on<SelectDeleteReason>(_onSelectDeleteReason);
//     on<DeselectDeleteReason>(_onDeselectDeleteReason);
//   }
//
//   Future<void> _onFetchDeleteReasons(FetchDeleteReasons event, Emitter<DeleteReasonState> emit) async {
//     emit(DeleteReasonLoadingState());
//     try {
//       final reasons = await repository.fetchDeleteReasons();
//       emit(DeleteReasonLoadedState(reasons: reasons, selectedReasonIds: {}));
//     } catch (e) {
//       emit(DeleteReasonErrorState(e.toString()));
//     }
//   }
//
//   void _onSelectDeleteReason(SelectDeleteReason event, Emitter<DeleteReasonState> emit) {
//     if (state is DeleteReasonLoadedState) {
//       final currentState = state as DeleteReasonLoadedState;
//       final updatedSelectedIds = Set<int>.from(currentState.selectedReasonIds)..add(event.reasonId);
//       emit(DeleteReasonLoadedState(reasons: currentState.reasons, selectedReasonIds: updatedSelectedIds));
//     }
//   }
//
//   void _onDeselectDeleteReason(DeselectDeleteReason event, Emitter<DeleteReasonState> emit) {
//     if (state is DeleteReasonLoadedState) {
//       final currentState = state as DeleteReasonLoadedState;
//       final updatedSelectedIds = Set<int>.from(currentState.selectedReasonIds)..remove(event.reasonId);
//       emit(DeleteReasonLoadedState(reasons: currentState.reasons, selectedReasonIds: updatedSelectedIds));
//     }
//   }
//
// }
//
//




import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/delete_account_repository_impl.dart';

import 'delete_account_event.dart';
import 'delete_account_state.dart';


class DeleteBloc extends Bloc<DeleteEvent, DeleteState> {
  final DeleteAccountRepository repository;

  DeleteBloc(this.repository) : super(DeleteInitialState()) {
    on<DeleteAccountRequest>(_onDeleteAccountRequest);
    on<FetchDeleteReasons>(_onFetchDeleteReasons);
    on<SelectDeleteReason>(_onSelectDeleteReason);
    on<DeselectDeleteReason>(_onDeselectDeleteReason);
  }

  Future<void> _onDeleteAccountRequest(
      DeleteAccountRequest event, Emitter<DeleteState> emit) async {
    emit(DeleteLoadingState());
    try {
      final success = await repository.postDeleteAccount(event.deleteAccount);
      if (success) {
        emit(DeleteAccountSuccessState());
      } else {
        emit(DeleteErrorState('Failed to delete account'));
      }
    } catch (e) {
      print('Error during account deletion: $e');
      emit(DeleteErrorState(e.toString()));
    }
  }

  Future<void> _onFetchDeleteReasons(
      FetchDeleteReasons event, Emitter<DeleteState> emit) async {
    emit(DeleteLoadingState());
    try {
      final reasons = await repository.fetchDeleteReasons();
      emit(DeleteReasonLoadedState(reasons: reasons, selectedReasonIds: {}));
    } catch (e) {
      print('Error fetching delete reasons: $e');
      emit(DeleteErrorState('Failed to fetch delete reasons: ${e.toString()}'));
    }
  }

  void _onSelectDeleteReason(
      SelectDeleteReason event, Emitter<DeleteState> emit) {
    if (state is DeleteReasonLoadedState) {
      final currentState = state as DeleteReasonLoadedState;
      final updatedSelectedIds =
      Set<int>.from(currentState.selectedReasonIds)..add(event.reasonId);
      emit(DeleteReasonLoadedState(
        reasons: currentState.reasons,
        selectedReasonIds: updatedSelectedIds,
      ));
    }
  }

  void _onDeselectDeleteReason(
      DeselectDeleteReason event, Emitter<DeleteState> emit) {
    if (state is DeleteReasonLoadedState) {
      final currentState = state as DeleteReasonLoadedState;
      final updatedSelectedIds =
      Set<int>.from(currentState.selectedReasonIds)..remove(event.reasonId);
      emit(DeleteReasonLoadedState(
        reasons: currentState.reasons,
        selectedReasonIds: updatedSelectedIds,
      ));
    }
  }
}
