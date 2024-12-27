import '../../data/delete_acc_model.dart';

abstract class DeleteAccountEvent {}

class DeleteAccountRequest extends DeleteAccountEvent {
  final DeleteAccount deleteAccount;

  DeleteAccountRequest(this.deleteAccount);
}
