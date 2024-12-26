import 'package:daiv/module/help_center/presentation/bloc/report_an_issue__event.dart';
import 'package:daiv/module/help_center/presentation/bloc/report_an_issue__state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/i_report_an_issue_repository.dart';


class ReporAnIssueBloc extends Bloc<ReporAnIssueEvent, ReportAnIssueState> {
  final IReportAnIssueRepository repository;

  ReporAnIssueBloc(this.repository) : super(ReportAnIssueLoadingState()) {
    on<FetchReporAnIssue>(_onFetchRaisedIssues);
    on<SelectReporAnIssue>(_onSelectReportIssue);
    on<DeSelectReporAnIssue>(_onDeselectReportIssue);
  }

  Future<void> _onFetchRaisedIssues(FetchReporAnIssue event, Emitter<ReportAnIssueState> emit) async {
    emit(ReportAnIssueLoadingState());
    try {
      final issues = await repository.fetchRaisedIssues();
      emit(ReportAnIssueLoadedState(issues: issues, selectedIssueIds: {}));
    } catch (e) {
      emit(ReportAnIssueErrorState(e.toString()));
    }
  }

  void _onSelectReportIssue(SelectReporAnIssue event, Emitter<ReportAnIssueState> emit) {
    if (state is ReportAnIssueLoadedState) {
      final currentState = state as ReportAnIssueLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedIssueIds)..add(event.issueId);
      emit(ReportAnIssueLoadedState(issues: currentState.issues, selectedIssueIds: updatedSelectedIds));
    }
  }

  void _onDeselectReportIssue(DeSelectReporAnIssue event, Emitter<ReportAnIssueState> emit) {
    if (state is ReportAnIssueLoadedState) {
      final currentState = state as ReportAnIssueLoadedState;
      final updatedSelectedIds = Set<int>.from(currentState.selectedIssueIds)..remove(event.issueId);
      emit(ReportAnIssueLoadedState(issues: currentState.issues, selectedIssueIds: updatedSelectedIds));
    }
  }
}
