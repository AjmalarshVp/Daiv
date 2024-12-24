import 'package:daiv/module/help_center/presentation/bloc/save_report_an_issue_bloc.dart';
import 'package:daiv/module/help_center/presentation/bloc/save_report_an_issue_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/i_save_report_issue_repository.dart';


class SaveReportIssueBloc extends Bloc<SaveReportIssueEvent, SaveReportIssueState> {
  final ISaveReportIssueRepository repository;

  SaveReportIssueBloc(this.repository) : super(SaveReportIssueInitialState()) {
    on<SaveReportIssueRequest>(_onSaveReportIssueRequest);
  }

  Future<void> _onSaveReportIssueRequest(SaveReportIssueRequest event, Emitter<SaveReportIssueState> emit) async {
    emit(SaveReportIssueLoadingState());
    try {
      final success = await repository.saveReportIssue(event.saveReportIssue);
      if (success) {
        emit(SaveReportIssueSuccessState());
      } else {
        emit(SaveReportIssueErrorState('Failed to save report issue'));
      }
    } catch (e) {
      emit(SaveReportIssueErrorState(e.toString()));
    }
  }
}
