// import '../../data/delete_acc_reason_model.dart';
//
// abstract class DeleteAccountState {}
//
// class DeleteAccountInitialState extends DeleteAccountState {}
//
// class DeleteAccountLoadingState extends DeleteAccountState {}
//
// class DeleteAccountSuccessState extends DeleteAccountState {}
//
// class DeleteAccountErrorState extends DeleteAccountState {
//   final String message;
//
//   DeleteAccountErrorState(this.message);
// }
//
//
//
//
// abstract class DeleteReasonState {}
//
// class DeleteReasonLoadingState extends DeleteReasonState {}
//
// class DeleteReasonLoadedState extends DeleteReasonState {
//   final List<DeleteReason> reasons;
//   final Set<int> selectedReasonIds;
//
//   DeleteReasonLoadedState({required this.reasons, required this.selectedReasonIds});
// }
//
// class DeleteReasonErrorState extends DeleteReasonState {
//   final String message;
//
//   DeleteReasonErrorState(this.message);
// }


import '../../data/delete_acc_reason_model.dart';

abstract class DeleteState {}

class DeleteInitialState extends DeleteState {}

class DeleteLoadingState extends DeleteState {}

class DeleteAccountSuccessState extends DeleteState {}

class DeleteErrorState extends DeleteState {
  final String message;

  DeleteErrorState(this.message);
}

class DeleteReasonLoadedState extends DeleteState {
  final List<DeleteReason> reasons;
  final Set<int> selectedReasonIds;

  DeleteReasonLoadedState({
    required this.reasons,
    required this.selectedReasonIds,
  });
}
