//
// import 'dart:convert';
//
// import 'package:daiv/core/network/network_service.dart';
// import 'package:daiv/module/help_center/data/model/faq_model.dart';
// import 'package:daiv/module/help_center/domain/i_help_center_repository.dart';
// import 'package:daiv/utils/constants/api_end_points.dart';
//
// import '../data/model/report_issue_model.dart';
// import '../data/model/save_report_issue_model.dart';
//
// class HelpCenterRepositoryImpl implements IHelpCenterRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<FaqModel> getFaqs() async {
//     try {
//       final response = await _networkService.get(
//         endpoint: ApiEndPoints.getFaq,
//       );
//
//       print(
//           '<=============================================================================================================>');
//       print('Response Body: ${ApiEndPoints.getFaq} ');
//
//       print('Response Body: ${response.body}');
//       print('Response Body: ${response.message}');
//
//       return FaqModel.fromJson(response.body);
//     } catch (e) {
//       print('Error wn network call: $e');
//       rethrow;
//     }
//   }
// }
//
//
//
// class ReportAnIssueRepositoryImpl implements IReportAnIssueRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<List<ReportAnIssueModel>> fetchRaisedIssues() async {
//     try {
//       final response = await _networkService.get(
//         endpoint: ApiEndPoints.getAllRaisedIssue,
//       );
//
//       print('Response Body: ${response.body}');
//       print('Response Message: ${response.message}');
//
//       // Check if the response body is a map or list
//       var data;
//       if (response.body is List) {
//         data = response.body;
//       } else if (response.body is Map) {
//         // If it's a map, check if it contains the expected list
//         data = response.body['issues']; // Assuming the response has a key 'issues'
//       }
//
//       if (data != null && data is List) {
//         return data.map((item) => ReportAnIssueModel.fromJson(item)).toList();
//       } else {
//         throw Exception('Invalid response format');
//       }
//     } catch (e) {
//       print('Error when making network call: $e');
//       rethrow;
//     }
//   }
// }
//
//
//
//
// class SaveReportIssueRepository implements ISaveReportIssueRepository {
//   final _networkService = NetworkService();
//
//   @override
//   Future<bool> saveReportIssue(SaveReportIssue saveReportIssue) async {
//     try {
//       final response = await _networkService.post(
//         endpoint: ApiEndPoints.postSaveReportAnIssue,
//         data: saveReportIssue.toJson(),
//
//       );
//
//       print('<=============================================================================================================>');
//       print('Request Body: ${jsonEncode(saveReportIssue.toJson())}');
//       print('Response Body: ${response.body}');
//       print('Response Message: ${response.message}');
//
//       if (response.code == 200 && response.body != null) {
//         final Map<String, dynamic> responseData = response.body;
//         if (responseData.containsKey('success') && responseData['success'] == true) {
//           return true;
//         } else {
//           throw Exception('Failed to save report issue: ${responseData['errorMessage'] ?? 'Unknown error'}');
//         }
//       } else {
//         throw Exception('Failed to save report issue: ${response.message}');
//       }
//     } catch (e) {
//       print('Error during saving report issue: $e');
//       throw Exception('Error saving report issue: $e');
//     }
//   }
// }


import 'dart:convert';

import '../../../core/network/network_service.dart';
import '../../../utils/constants/api_end_points.dart';
import '../data/model/faq_model.dart';
import '../data/model/report_issue_model.dart';
import '../data/model/save_report_issue_model.dart';
import 'i_help_center_repository.dart';

class HelpCenterRepositoryImpl implements IHelpCenterRepository {
  final _networkService = NetworkService();

  @override
  Future<FaqModel> getFaqs() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getFaq,
      );
      print('Response Body: ${response.body}');
      return FaqModel.fromJson(response.body);
    } catch (e) {
      print('Error when making network call: $e');
      rethrow;
    }
  }

  @override
  Future<List<ReportAnIssueModel>> fetchRaisedIssues() async {
    try {
      final response = await _networkService.get(
        endpoint: ApiEndPoints.getAllRaisedIssue,
      );
      print('Response Body: ${response.body}');
      var data = response.body is List ? response.body : response.body['issues'];

      if (data is List) {
        return data.map((item) => ReportAnIssueModel.fromJson(item)).toList();
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      print('Error when making network call: $e');
      rethrow;
    }
  }

  @override
  Future<bool> saveReportIssue(SaveReportIssue saveReportIssue) async {
    try {
      final response = await _networkService.post(
        endpoint: ApiEndPoints.postSaveReportAnIssue,
        data: saveReportIssue.toJson(),
      );
      print('Request Body: ${jsonEncode(saveReportIssue.toJson())}');
      print('Response Body: ${response.body}');

      if (response.code == 200 && response.body != null) {
        final Map<String, dynamic> responseData = response.body;
        if (responseData['success'] == true) {
          return true;
        } else {
          throw Exception('Failed to save report issue');
        }
      } else {
        throw Exception('Failed to save report issue');
      }
    } catch (e) {
      print('Error during saving report issue: $e');
      throw Exception('Error saving report issue: $e');
    }
  }
}
