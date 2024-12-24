import '../../data/model/save_report_issue_model.dart';

abstract class SaveReportIssueEvent {}

class SaveReportIssueRequest extends SaveReportIssueEvent {
  final SaveReportIssue saveReportIssue;

  SaveReportIssueRequest(this.saveReportIssue);
}
