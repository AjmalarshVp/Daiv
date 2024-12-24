import '../../data/delete_acc_reason_model.dart';

abstract class DeleteReasonState {}

class DeleteReasonLoadingState extends DeleteReasonState {}

class DeleteReasonLoadedState extends DeleteReasonState {
  final List<DeleteReason> reasons;
  final Set<int> selectedReasonIds;

  DeleteReasonLoadedState({required this.reasons, required this.selectedReasonIds});
}

class DeleteReasonErrorState extends DeleteReasonState {
  final String message;

  DeleteReasonErrorState(this.message);
}