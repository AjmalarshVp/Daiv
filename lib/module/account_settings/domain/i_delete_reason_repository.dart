
import '../data/delete_acc_reason_model.dart';

abstract class IDeleteReasonRepository {
  Future<List<DeleteReason>> fetchDeleteReasons();
}