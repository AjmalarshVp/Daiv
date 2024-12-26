import 'dart:convert';
import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/model/save_report_issue_model.dart';
import 'i_save_report_Issue_repository.dart';

class SaveReportIssueRepository implements ISaveReportIssueRepository {
  final _networkService = NetworkService();

  @override
  Future<bool> saveReportIssue(SaveReportIssue saveReportIssue) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postSaveReportAnIssue,
        data: saveReportIssue.toJson(),
      );

      print('<=============================================================================================================>');
      print('Request Body: ${jsonEncode(saveReportIssue.toJson())}');
      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      if (response.code == 200 && response.body != null) {
        final Map<String, dynamic> responseData = response.body;
        if (responseData.containsKey('success') && responseData['success'] == true) {
          return true;
        } else {
          throw Exception('Failed to save report issue: ${responseData['errorMessage'] ?? 'Unknown error'}');
        }
      } else {
        throw Exception('Failed to save report issue: ${response.message}');
      }
    } catch (e) {
      print('Error during saving report issue: $e');
      throw Exception('Error saving report issue: $e');
    }
  }
}
