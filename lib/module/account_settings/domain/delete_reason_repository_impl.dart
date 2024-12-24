import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/delete_acc_reason_model.dart';
import 'i_delete_reason_repository.dart';

class DeleteReasonRepositoryImpl implements IDeleteReasonRepository {
  final _networkService = NetworkService();

  @override
  Future<List<DeleteReason>> fetchDeleteReasons() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getdeleteAccReason,
      );

      print('<=============================================================================================================>');
      print('Response Body: ${ApiEndPoints.getdeleteAccReason}');
      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      final List<dynamic> data = response.body;
      return data.map((e) => DeleteReason.fromJson(e)).toList();
    } catch (e) {
      print('Error in network call: $e');
      rethrow;
    }
  }
}
