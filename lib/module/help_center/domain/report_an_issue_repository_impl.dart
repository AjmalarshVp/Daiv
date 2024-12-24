import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/model/report_issue_model.dart';
import 'i_report_an_issue_repository.dart';

class ReportAnIssueRepositoryImpl implements IReportAnIssueRepository {
  final _networkService = NetworkService();

  @override
  Future<List<ReportAnIssueModel>> fetchRaisedIssues() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAllRaisedIssue,
      );

      print('Response Body: ${response.body}');
      print('Response Message: ${response.message}');

      // Check if the response body is a map or list
      var data;
      if (response.body is List) {
        data = response.body;
      } else if (response.body is Map) {
        // If it's a map, check if it contains the expected list
        data = response.body['issues']; // Assuming the response has a key 'issues'
      }

      if (data != null && data is List) {
        return data.map((item) => ReportAnIssueModel.fromJson(item)).toList();
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error when making network call: $e');
      rethrow;
    }
  }
}
