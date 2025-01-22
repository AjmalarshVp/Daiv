//
// import '../data/delete_acc_model.dart';
// import '../data/delete_acc_reason_model.dart';
//
// abstract class IDeleteAccountRepository {
//   Future<bool> postDeleteAccount(DeleteAccount deleteAccount);
// }
//
//
//
// abstract class IDeleteReasonRepository {
//   Future<List<DeleteReason>> fetchDeleteReasons();
// }


import '../data/delete_acc_model.dart';
import '../data/delete_acc_reason_model.dart';

abstract class IDeleteAccountRepository {
  Future<bool> postDeleteAccount(DeleteAccount deleteAccount);
  Future<List<DeleteReason>> fetchDeleteReasons();
}
