import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/i_delete_reason_repository.dart';
import 'delete_acc_reason_event.dart';
import 'delete_acc_reason_state.dart';

class DeleteReasonBloc extends Bloc<DeleteReasonEvent, DeleteReasonState> {
  final IDeleteReasonRepository repository;

  DeleteReasonBloc(this.repository) : super(DeleteReasonLoadingState()) {
    on<FetchDeleteReasons>(_onFetchDeleteReasons);
    on<SelectDeleteReason>(_onSelectDeleteReason);
    on<DeselectDeleteReason>(_onDeselectDeleteReason);
  }

  Future<void> _onFetchDeleteReasons(FetchDeleteReasons event, Emitter<DeleteReasonState> emit) async {
    emit(DeleteReasonLoadingState());
    try {
      final reasons = await repository.fetchDeleteReasons();
      emit(DeleteReasonLoadedState(reasons: reasons, selectedReasonIds: {}));
    } catch (e) {
      emit(DeleteReasonErrorState(e.toString()));
    }
  }

  void _onSelectDeleteReason(SelectDeleteReason event, Emitter<DeleteReasonState> emit) {
    if (state is DeleteReasonLoadedState) {
      final currentState = state as DeleteReasonLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedReasonIds)..add(event.reasonId);
      emit(DeleteReasonLoadedState(reasons: currentState.reasons, selectedReasonIds: updatedSelectedIds));
    }
  }

  void _onDeselectDeleteReason(DeselectDeleteReason event, Emitter<DeleteReasonState> emit) {
    if (state is DeleteReasonLoadedState) {
      final currentState = state as DeleteReasonLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedReasonIds)..remove(event.reasonId);
      emit(DeleteReasonLoadedState(reasons: currentState.reasons, selectedReasonIds: updatedSelectedIds));
    }
  }

  }


