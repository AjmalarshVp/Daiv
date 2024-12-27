abstract class SaveReportIssueState {}

class SaveReportIssueInitialState extends SaveReportIssueState {}

class SaveReportIssueLoadingState extends SaveReportIssueState {}

class SaveReportIssueSuccessState extends SaveReportIssueState {}

class SaveReportIssueErrorState extends SaveReportIssueState {
  final String message;

  SaveReportIssueErrorState(this.message);
}
