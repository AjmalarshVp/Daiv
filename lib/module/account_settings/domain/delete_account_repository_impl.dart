// import 'dart:convert';
// import '../../../core/network/network_service.dart';
// import '../../../utils/constants/api_end_points.dart';
// import '../data/delete_acc_model.dart';
// import '../data/delete_acc_reason_model.dart';
// import '../domain/i_delete_account_repository.dart';
//
// class DeleteAccountRepository implements IDeleteAccountRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<bool> postDeleteAccount(DeleteAccount deleteAccount) async {
//     try {
//       final response = await _networkService.post(
//         endpoint: ApiEndPoints.postDeleteAccount,
//         data: deleteAccount.toJson(),
//       );
//
//       print('<=============================================================================================================>');
//       print('Request Body: ${jsonEncode(deleteAccount.toJson())}');
//       print('Response Body: ${response.body}');
//       print('Response Message: ${response.message}');
//
//       if (response.code == 200 && response.body != null) {
//         final Map<String, dynamic> responseData = response.body;
//         if (responseData.containsKey('success') && responseData['success'] == true) {
//           return true;
//         } else {
//           throw Exception('Failed to delete account: ${responseData['errorMessage'] ?? 'Unknown error'}');
//         }
//       } else {
//         throw Exception('Failed to delete account: ${response.message}');
//       }
//     } catch (e) {
//       print('Error during account deletion: $e');
//       throw Exception('Error deleting account: $e');
//     }
//   }
// }
//
//
//
//
//
// class DeleteReasonRepositoryImpl implements IDeleteReasonRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<List<DeleteReason>> fetchDeleteReasons() async {
//     try {
//       final response = await _networkService.get(
//         endpoint: ApiEndPoints.getdeleteAccReason,
//       );
//
//       print('<=============================================================================================================>');
//       print('Response Body: ${ApiEndPoints.getdeleteAccReason}');
//       print('Response Body: ${response.body}');
//       print('Response Message: ${response.message}');
//
//       final List<dynamic> data = response.body;
//       return data.map((e) => DeleteReason.fromJson(e)).toList();
//     } catch (e) {
//       print('Error in network call: $e');
//       rethrow;
//     }
//   }
// }



import 'dart:convert';
import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/delete_acc_model.dart';
import '../data/delete_acc_reason_model.dart';
import '../domain/i_delete_account_repository.dart';

class DeleteAccountRepository implements IDeleteAccountRepository {
  final _networkService = NetworkService();

  @override
  Future<bool> postDeleteAccount(DeleteAccount deleteAccount) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postDeleteAccount,
        data: deleteAccount.toJson(),
      );

      print(
          '<=============================================================================================================>');
      print('Request Body: ${jsonEncode(deleteAccount.toJson())}');
      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      if (response.code == 200 && response.body != null) {
        final Map<String, dynamic> responseData = response.body;
        if (responseData.containsKey('success') &&
            responseData['success'] == true) {
          return true;
        } else {
          throw Exception(
              'Failed to delete account: ${responseData['errorMessage'] ?? 'Unknown error'}');
        }
      } else {
        throw Exception('Failed to delete account: ${response.message}');
      }
    } catch (e) {
      print('Error during account deletion: $e');
      throw Exception('Error deleting account: $e');
    }
  }

  @override
  Future<List<DeleteReason>> fetchDeleteReasons() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getdeleteAccReason,
      );

      print(
          '<=============================================================================================================>');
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
