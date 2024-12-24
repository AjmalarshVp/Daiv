
import '../../data/model/report_issue_model.dart';

abstract class ReportAnIssueState {}

class ReportAnIssueLoadingState extends ReportAnIssueState {}

class ReportAnIssueLoadedState extends ReportAnIssueState {
  final List<ReportAnIssueModel> issues;
  final Set<int> selectedIssueIds;

  ReportAnIssueLoadedState({required this.issues, required this.selectedIssueIds});
}

class ReportAnIssueErrorState extends ReportAnIssueState {
  final String message;

  ReportAnIssueErrorState(this.message);
}
