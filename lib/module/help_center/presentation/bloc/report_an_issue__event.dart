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
