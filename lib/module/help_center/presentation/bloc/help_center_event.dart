import '../../data/model/save_report_issue_model.dart';

abstract class HelpCenterEvent {}

class FetchFaq extends HelpCenterEvent {}

class SearchFaq extends HelpCenterEvent {
  final String query;
  SearchFaq(this.query);
}


abstract class ReporAnIssueEvent {}

class FetchReporAnIssue extends ReporAnIssueEvent {}

class SelectReporAnIssue extends ReporAnIssueEvent {
  final int issueId;

  SelectReporAnIssue(this.issueId);
}

class DeSelectReporAnIssue extends ReporAnIssueEvent {
  final int issueId;

  DeSelectReporAnIssue(this.issueId);
}



abstract class SaveReportIssueEvent {}

class SaveReportIssueRequest extends SaveReportIssueEvent {
  final SaveReportIssue saveReportIssue;

  SaveReportIssueRequest(this.saveReportIssue);
}
