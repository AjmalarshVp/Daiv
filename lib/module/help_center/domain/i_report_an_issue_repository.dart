
import '../data/model/report_issue_model.dart';

abstract class IReportAnIssueRepository {
  Future<List<ReportAnIssueModel>> fetchRaisedIssues();
}
