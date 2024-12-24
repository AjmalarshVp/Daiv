
import '../data/delete_acc_model.dart';

abstract class IDeleteAccountRepository {
  Future<bool> postDeleteAccount(DeleteAccount deleteAccount);
}
