// import '../../data/delete_acc_model.dart';
//
// abstract class DeleteAccountEvent {}
//
// class DeleteAccountRequest extends DeleteAccountEvent {
//   final DeleteAccount deleteAccount;
//
//   DeleteAccountRequest(this.deleteAccount);
// }
//
// abstract class DeleteReasonEvent {}
//
// class FetchDeleteReasons extends DeleteReasonEvent {}
//
// class SelectDeleteReason extends DeleteReasonEvent {
//   final int reasonId;
//
//   SelectDeleteReason(this.reasonId);
// }
//
// class DeselectDeleteReason extends DeleteReasonEvent {
//   final int reasonId;
//
//   DeselectDeleteReason(this.reasonId);
// }


import '../../data/delete_acc_model.dart';

abstract class DeleteEvent {}

class DeleteAccountRequest extends DeleteEvent {
  final DeleteAccount deleteAccount;

  DeleteAccountRequest(this.deleteAccount);
}

class FetchDeleteReasons extends DeleteEvent {}

class SelectDeleteReason extends DeleteEvent {
  final int reasonId;

  SelectDeleteReason(this.reasonId);
}

class DeselectDeleteReason extends DeleteEvent {
  final int reasonId;

  DeselectDeleteReason(this.reasonId);
}
