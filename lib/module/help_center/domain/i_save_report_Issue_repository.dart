import '../data/model/save_report_issue_model.dart';

abstract class ISaveReportIssueRepository {
  Future<bool> saveReportIssue(SaveReportIssue saveReportIssue);
}
