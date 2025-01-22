//
// import 'package:daiv/module/help_center/data/model/faq_model.dart';
//
// import '../data/model/report_issue_model.dart';
// import '../data/model/save_report_issue_model.dart';
//
// abstract interface class IHelpCenterRepository {
//
//   Future <FaqModel> getFaqs ();
// }
//
// abstract class ISaveReportIssueRepository {
//   Future<bool> saveReportIssue(SaveReportIssue saveReportIssue);
// }
//
// abstract class IReportAnIssueRepository {
//   Future<List<ReportAnIssueModel>> fetchRaisedIssues();
// }


import '../data/model/faq_model.dart';
import '../data/model/report_issue_model.dart';
import '../data/model/save_report_issue_model.dart';

abstract class IHelpCenterRepository {
  Future<FaqModel> getFaqs();

  Future<List<ReportAnIssueModel>> fetchRaisedIssues();

  Future<bool> saveReportIssue(SaveReportIssue saveReportIssue);
}
